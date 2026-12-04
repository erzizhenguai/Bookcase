export type Book = { id:string; title:string; titleZh:string; level:string; category:string; minutes:number; emoji:string; color:string; description:string };
export const books: Book[] = [
{id:'little-seed',title:'A Little Seed',titleZh:'一颗小种子',level:'启蒙',category:'Nature',minutes:5,emoji:'🌱',color:'mint',description:'Follow a tiny seed as it grows into a beautiful flower.'},
{id:'happy-cat',title:'The Happy Cat',titleZh:'快乐的小猫',level:'启蒙',category:'Animals',minutes:4,emoji:'🐱',color:'peach',description:'A little cat finds fun things in the garden.'},
{id:'red-apple',title:'I Like Apples',titleZh:'我喜欢苹果',level:'入门',category:'Food',minutes:4,emoji:'🍎',color:'lemon',description:'Learn colors and fruit with a cheerful little story.'},
{id:'my-family',title:'My Family',titleZh:'我的家人',level:'启蒙',category:'Family',minutes:5,emoji:'🏡',color:'lavender',description:'Meet the people who make a family special.'}
];
