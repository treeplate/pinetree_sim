import Foundation

enum Happiness {case happy, sad}
class Tree: CustomStringConvertible {
  init(_ name: String, _ cones: Set<Pinecone>, _ leaves: Set<Leaf>) {
    self.cones = cones
    self.leaves = leaves
    self.name = name
    for cone in cones {
      cone.tree = self
      Pinecone.homeless.remove(cone)
    }
    for leaf in leaves {
      leaf.tree = self
      Leaf.homeless.remove(leaf)
    }
  }
  var cones: Set<Pinecone>
  var leaves: Set<Leaf>
  var name: String
  var description: String {
    return "\(name), the tree with \(cones) and \(leaves)"
  }
  var idescription: String {
    return "in \(name)";
  }
}



class Leaf: CustomStringConvertible, Hashable {
  static var leaves: Int = 0
  static var homeless: Set<Leaf> = [];
  func hash(into hasher: inout Hasher) {hasher.combine(self.id)}
  static func ==(sel: Leaf ,b: Leaf) -> Bool {return sel.equ(b) }
  func equ(_ b: Leaf) -> Bool {return self.id == b.id }
  var description: String {
    return "\(name)"
  }
  var tree : Tree? = nil
  let id: Int
  init(_ name: String) {
    self.name = name
    self.id = Leaf.leaves + 1
    Leaf.leaves += 1
    Leaf.homeless.insert(self)
  }

  func fall() {
    if(tree != nil) {
      tree!.leaves.remove(self)
      tree = nil
    }
  }

  var happyness: Happiness {
    return (tree?.leaves.count ?? Leaf.homeless.count) >= 4 ? .happy : .sad
  }

  func happyState() -> String {
    return "\(self) is \(happyness) \(tree?.idescription ?? "on the ground") with \(tree?.leaves ?? Leaf.homeless) as friends"
  } 
  let name: String
}
class Pinecone: CustomStringConvertible, Hashable {
  func hash(into hasher: inout Hasher) {hasher.combine(self.id)}
  static func ==(sel: Pinecone,b: Pinecone) -> Bool {return sel.equ(b) }
  func equ(_ b: Pinecone) -> Bool {return self.id == b.id }
  static var cones: Int = 0
  static var homeless: Set<Pinecone> = [];
  init(_ name: String){
    self.id = Pinecone.cones + 1
    self.name = name
    print("#\(id) \(name)")
    Pinecone.cones += 1
    Pinecone.homeless.insert(self)
  }
  let id: Int
  var tree : Tree? = nil
  func fall() -> Pinecone {
    if(tree != nil) {
      tree!.cones.remove(self)
      tree = nil
    }
    return self
  }
  let name: String
  var happyness: Happiness {
    return (tree?.cones.count ?? Pinecone.homeless.count) >= 4 ? .happy : .sad
  }
  var description: String {
    return "\(name)"
  }
  func happyState() -> String {
    return "\(self) is \(happyness) \(tree?.idescription ?? "on the ground") with \(tree?.cones ?? Pinecone.homeless) as friends"
  } 
}

func main() {
  let tree = Tree("Mr. Tree", [Pinecone("Joel").fall(), Pinecone("Joey"), Pinecone("Joe"), Pinecone("Yoel")], [Leaf("L"), Leaf("E"), Leaf("A"), Leaf("F")])
  tree.cones.first!.fall()
  print("\(tree)")
}
main()
