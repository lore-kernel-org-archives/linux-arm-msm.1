Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998046;
	b=sr+T5RMMXpLcCORuxAsR44Gj4F55XBRDYiGKa5GCEixS8TvVinZ4StTBo+PEvVNnz3/6
	 6rabPK2VQDmqrzoOPC7omXfJvW5rp5f2xrRMcoLDvboUk3WBFmeqN/dotPmRAdFVstPTy
	 71nALn+ormtnUzYJDsfCS+zBuBWdKLnnHbEjOHiCOPGUceZRQ5+tY6dvS5Fr5uswVr3z9
	 nL8MOh3a0QYdQ8ERoNzNcQTH21VrfneI5DLvffCxhwfhNVJCo/DMbRO9BbBoq0UKYDzuW
	 I3rNxLbqrfkmuqLSvRNYUhGpXGkoW2VMhI3DcmTPNrxcVk/TkaeTXp1DeL9IY6ALvcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998046;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
	b=GSO+v87E3qM5Z6Abb2/QWAwfION9NEsQDOR8dFbtSK84XspP49UREBCQRs3pu/c2Ird9
	 OC+u5ZQyNJRjD/6ZfWXO84cj6fdcm8uze0DGqmhN7cLIa8PZ+6THGWz+VFM1ckyvyRFFb
	 3rl28hKkDJyxsZ7E4WLWQLFS5V3zo010QQAV/iuW2I6PbeW4B9jS0vzc+ltFGMsfzLRSd
	 RjM62eGggiZEIFsO3VYzSoKrd6IOJYiuekRwzurWfvaVwknk1JbGdUH8lyQ1YcDLUNQDs
	 HiSuyg+qiVFg+t4kgU6sy3m92bmxiPrndksH7/kOLwuGzEjne1xL4H1I36i8NJTT5+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF281606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF281606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dn5wora1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkpGNGAm
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6271483871
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=; b=dn5wora16WVj82JR
	+Rsi1qOos0c/2ZkULCo436uRfhS+wFohQs8zVO50X7d0FRKCB7q5mH30zlHzBHpH
	IHWh3kZbVzlnarc2CfCIUUZLlcUJH0W44fLgpqYx/dgWni6Qi64cKD4tom45TWav
	2Qj6ERFdHeC2/AmSmesNnWb4zuC9ClEW1S+nr+lQfyFtitxTRLy7aliR3VVf93zH
	4PZCqNDwTnqaFuOqZ0dMX0z+nM2wG07q8n3TzLHpyxULWwIUH9jBWKf8FqsWesvw
	GpadnuLI2z9GpueMM50ExhQNTovIgeCSLk5aFepCutILJuj7ALhh9qg2Z6iVTMdE
	1mR/RQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhjbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:07:24 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso57797e0c.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998044; x=1797602844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=CkpGNGAmId3Ohb0h/DDhOiulzJxNtOIkQLCeh0Up0UcE3uIwNSX2ikIS1mfCVYnyjO
         ipZYgVJbEhqXM91+EdhUx4MYQ8vmHgQr8zbZ2SGwqcauD9hUunF24SDyEmTQzLA+Kw0L
         c0NrDN4CG1r0ZNZVKDa/O5OYrybPECOIhunHciuh2W4T72uUSvC8l8UdRRmzrXPL/+F/
         VtY/Sn9zyZze6of8Z/wW8CqeaWIzpxPt0gcRX+6A0ESaN7uiGASO8rjEHq/ElK7UT2I/
         dFjKcuCJ9BSUtVsvX8LDi8/tLC+6Q7ovlN7q3/HW9Nr7CUZN8fJnwJQ1K7/Oo56pg3OO
         S36g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998044; x=1797602844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ITj0WaPp1Z1ciUyJaGauQESQ8jvadlFOKoXqQfNZ8Q=;
        b=pmkxUAwGPZoyv6UxRmJ8qZs9lkKTiu19jELfl7GFx7OGyC3rM3g/GOSRvs6vbT+p1+
         hOTV7x6mTNd54stJRz5/6ZPQE+kCKV9Z3RdbDw+9MlCKKYbf59bw6k6RMUQOCjs1TnCJ
         sLzeZIh9b4vLXgwS0BmgGsAa8N0Yf0xFrLOG6sZBf/5By/HVwgOuoEJjsUCxrzdrGBP0
         0ZX/NhGXqohbOdQfdCgrHIqCOFSLf+F+OoEKhLq1v5n1BgBFpfnNwe9vkCAIwiiAaXrp
         dFQ8Jdrr4EqVKuttjbkGQk4Tk19V4XYOFE2hCAdC3TJ3Mb1jtreJXeEeiLV7EA7oCVEa
         kSEw==
X-Forwarded-Encrypted: i=1; AL+hErFyqnwTP64Cj8Wat+ukAY2RYciGUXAiRwVLQUQAZz9yuHaV1otPNY/SsioSHwSrK/BwyUWS7yB3LaVOfYLY@vger.kernel.org
X-Gm-Message-State: AB4q+uGqhxjdeZ4zzv/Kurk/3D8kikFDUV9pP/Hc7LTPPHyZHBGmFWTF
	r1Bk9kMyWE0gw4j6sZPSbg/TcAHeFj7Vb+cBjgyljQE0mhkQS/DFh1CSYRZEPw8pqDxYcbR4smY
	986mDPS4AEBte71d0wnNmO2ik99c1yT6XYKXg01Yql3TF8DCAmXGDxgx2SFwqdFyNaQJ3
X-Gm-Gg: AZFdTZfWf0Zldg+HQv5kfj/zKxHUcKk9heP6YH+8lM2naLI1lDWOjJiItfT2dZbFPbZ
	R3uYRHxvUptrGM9DCDTULX4IpyQt75S2re+qc0yLgSuwtos08cf+mXz82AARr4FlwSE5XLXw82E
	TFyZjX+BYe7ScXMg4jM9rxPzXO/pOFbeob2iFEy0IaQ++3y+q/6ER1eSgyDsTm9jBr6PV0wxdg2
	ezCVmP0w+owYymmth94xLG1lxEfXpqFHHd7YwJpB6qpcMNa1OSdA5deDiIbPyHHsPuL1dMJM3zl
	NipT1QQZpiLtCuPdf3T8sQ7vOeV7V3hdcBLcRrKrqI1NUJpEvGYttnvBp78uoVx3DMC6Pxo6d7p
	PDI2D6IdDHf/R0w+S2gcwukWb3rakbS5My86jYhx0Pyhot250uSSpXErt8vMxzuA7BKKYyjc=
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769341e0c.5.1796998044108;
        Fri, 11 Dec 2026 06:07:24 -0800 (PST)
X-Received: by 2002:ac5:c011:0:10b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f06c0c949cmr769244e0c.5.1796998043418;
        Fri, 11 Dec 2026 06:07:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm82099766b.35.2026.12.11.06.07.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:22 -0800 (PST)
Message-ID: <e7abd6fe-ca49-41e6-9762-085ec9fb38e9@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:20 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: IY9v3DjhaLHwOuHz2Fvou692B9u7qSaK
X-Proofpoint-ORIG-GUID: IY9v3DjhaLHwOuHz2Fvou692B9u7qSaK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX2qrCRy3/MzEK
 oBgbIezMyjAM0pHbLL8TjxREVmIKycIsU9DNfILqq3TwwTeSMjORbias2ydLfXwPKjsZcAU4hYd
 MFlMXSqV19A1yr+wCyNQTnu9dN8JmiLP1AusBTd7S8aRjVYCHS5nl574+kSZLrVKH2vd/gwhrA7
 uXXbJxLxE02h7aQ/XHfyvt6kGXdT4TMMJ8zf1PzAn4WvWdEjU2HtjQshjOIfwvHuC/GxygC5o0F
 I9pPce+7XUlt/yeW/4eQBQ1l3jNkf6qNw+2Zp04yk5kFEX88Q9z8trrkWJCf568e7tTaYxHw3C8
 zs20vGK12qZo94RuuULe/O7pwYFDMEDpeWOPdoqA3rLVO1pDpZllxo+5k5CS+p8epX+qQPCpMqi
 R4hLAXeykk0O40KOgyTnrxmhamR65roORf+g39wxlg7PWy27Ig/Yys3BwmJvLfi328OAcFVfSbK
 Irs2XNup+Fhy0fBHt6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX81J5u7TwBsNy
 4v9RYK78oXWuPWs8mKwziLdk83TGLcrHQgLg5x8YTt6JRip/d8z46oGp0gt5I6mgYuvoeWhLH5B
 EW1Zv/aG5B5CQX9sGSd7yWfEXFCjGEQ=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c039c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---

[...]

> @@ -639,6 +700,14 @@ &sdhc_2 {
>  &tlmm {
>  	gpio-reserved-ranges = <40 4>, <52 4>;
>  
> +	bt_en_state: bt-enable-state {
> +		pins = "gpio21";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop output-low from both, the PMU driver is here to take care of
the GPIO state

Konrad
