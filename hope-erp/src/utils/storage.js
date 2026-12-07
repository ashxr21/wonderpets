// Read-only peek at LocalStorage used by Sales and Reports to Look up other modules' dataaaaa
export function readStore(key, fallback){
    
    try{
    
        const s = localStorage.getItem(key)
        
        return s ? JSON.parse(s) : fallback
   
    } catch {
    
   
    try{
        
        const s = localStorage.getItem(key) 
        
        return s ? JSON.parse(s) : fallback 
    
    } catch {
        
        return fallback
    
    }
}
