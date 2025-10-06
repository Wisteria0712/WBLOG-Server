<!DOCTYPE html>
<html lang="zh-CN">
    <head>
        <meta charset="UTF-8">
        <title>${title}</title>
    </head>
    <body style="font-family: 'Microsoft YaHei', sans-serif; max-width: 600px; margin: 0 auto; padding: 20px;">
        <div style="border: 1px solid #e0e0e0; border-radius: 8px; padding: 30px;">
            <h2 style="color: #333; text-align: center;">${title}</h2>
            <p style="font-size: 16px; line-height: 1.6;">您好，</p>
            <p style="font-size: 16px; line-height: 1.6;">您的验证码是：</p>
            <div style="text-align: center; margin: 20px 0; padding: 15px; background-color: #f9f9f9; border-radius: 4px;">
                <span style="font-size: 24px; font-weight: bold; letter-spacing: 4px; color: #165DFF;">${code}</span>
            </div>
            <p style="font-size: 16px; line-height: 1.6;">该验证码使用后即失效。</p>
            <p style="font-size: 16px; line-height: 1.6;">发送时间：${currentDate}</p>
        </div>
    </body>
</html>