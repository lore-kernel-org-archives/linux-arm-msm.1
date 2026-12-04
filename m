Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370291;
	b=4pNARz7Bv+XTliZiOcVud3SW7TQGyYw9UZ1uukXcQBKrmgmEGdYNEhXUqqzEaQ9IEfOP
	 +PznmMPpgUIWeg3SFTxof6Bcq+rTIjjCr/cbwdRixqk8w2VeZvluhpJv/tk8/aNW2enSf
	 zc+xSJGRjOQmsP7TwGGmdJTwLLUJUQwY1Ws5tGsB3h5+msBKJgIm4oIlJ2SW5XzKoDthq
	 MfDiJgjTVpcp1XkFVANExcuGpvNclKP68ACvpJDrSGg+srHAFqzn/alafGyAPn2jseJ3I
	 5J0tvtFWW9p51+Z/5nHwDOnhUITyxBlcSsxmSTEzSndXxXZsvWAua82uze6j8o0Rh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
	b=QW46h73umxbt7tSrLIwrRSBL/b7X0/O1Tk5uV2yrL9AAzfpj2zQ+NOgyDBIzcHGXh7Yb
	 nHb2CIPvfxBSFmC5737iEROUxQiHX+lc7auoKtKN/abs9JesqDmJgyDdcl0FMhM/CEmF5
	 YJ2eNebFgOcv0aU50wvL9TmG3+7iIhP32Ej94Je8A4dmYzG8rU9tOuXo9mMpZRyXi3Y5v
	 Q6eCPbMhW8Ue4hodLK9NefoNWL/Ja7r6gcMeGt/pD1ppRASHm64wBZwsy0JvPCDk6UZwG
	 Tu0q1jT4KDgfLHIRdDm1hRgYe8j97ffUYq1LLLl40E+m7mifefCcqqGh/CxfUupxgCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C46606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C46606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GlJ12348500
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=; b=KuTM8NgPeBNbIYXo
	u65s5FiGnKj0OJ1ict/+ns5zJ3XEjwQjnn/nhANS+TGKHHLDvAKOGQ/FYNslAC8C
	DGPIaHjEBgwYrq/bWMg7DW34W0d1YN6va/9msfggnsbox3DSlZOYwDGwyzGEILbQ
	BCBlc2KGpAeG8kADLjmQ3q8gsMI8rx3liP66TWdW8CfVqrXIsSOuUihohZP5hCNg
	EPtjA5pBppaZQi4KLPj1bxlG7ezS93tZG80mhq4Fiw4YQzWr4fedGRkCjvHwLHkb
	tjTy939rH1akdG6MYzex+XUTHxpgf/S16ZcH3GgcLcNdpJ9IRFfxQDvPuYkSaxKo
	kde8CA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ugdaf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:44:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3ba8so97831685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370289; x=1796975089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=dClurBshx5gmR07YnXsDs3p97b2ixewy71a7U54cBQcsZJzx7HfhApTWbRFmiIy1F5
         DqSQ03F5cPQPILUJ33ZkDiqr1LrpF5/oCVi09Akp6oy1Ak6crJQX+Mw0r8n55isNOCrx
         QVJi480Nj0iPrF3pmwg5JuglIuSJdjAIpshAvyj+W3jD3oAuFOKjvjUyHd/W0MQvU6tk
         Hem4I6kf3wLeLXmQmU1BghyBHtbvFVd7WbVfJdNfES68mN6YyBLYIAzQExNLunvNMY1O
         6f9/2IfxSgR0Mr1wDhv14a4UkG/qk237pTHXLAbI0SX3PotI2jnsrKu/DGP1AfVP/lfw
         KgQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370289; x=1796975089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=ddIms8ArYKEcTnKkFfi+NozQnRlPeRjdXxqtHJkQol7gLX+kA1qguFyxnk22LwzYmm
         j50FYp3M3oEF3sXQ4SBZtsuEi6U/gxHydkWEGZzUnssJSmc/DmPEVRfN/XAZSQ9XaD38
         UQu0Q2jEmjTQsSXL/eYbiGDlwiMobYiBjn4+9iu9XH6FS6H3t9GaKFnGoR5kYIYnzcMS
         OfGICQL3g4XOr4Xf97b1kZ2n2Sfz0jBxn/1qw+QyRYpwjOH4qBjFH6iEnDJF02d7+OSX
         neFudCMT1kLE4MSpTxyBj8GCvgEe8vItCr9MsM1NHDztbF6LEfHniuUB+gwqAfSZYpWb
         FkGw==
X-Forwarded-Encrypted: i=1; AL+hErH3/v8K/8nmQkjWGkgzsLxA4AWNtUjTfaGOna8IQLgOOcZA0ydPPBEZ7aTx/D4A3FPw81rHQ4rKBSd1KSDs@vger.kernel.org
X-Gm-Message-State: APuU4Z84V5wMQiWYg5Tni+hfJr+mkCgkhhacLdphoGr4NmVTVrnGHE8M
	UvrnD/yoec9PmObjTLp2YJf79kxMIkksvQOmV4YVKEoWuQLZgkJUu2ZQW7w24htBPzd9UyedYfZ
	lSiZmdPhayrnEHjCMxOnqFr2+lGppEF/0IdyF/K6ik5NFG0cOmG0PiwVUSxqexToHodjt
X-Gm-Gg: AZFdTZeQ9CQVC8HiDkW8yE7ySduL7cX6jpOXRwqf7U866mqiJ6razNpEvLYRYCe6gqd
	KuWlhUgZ7tL3EJHgGGfB7beiNDJA6lMk6RSNoNsxsV3kXqwgpuBM5GqKpMTwlgsEqbjxS/umiBW
	5m7ky+tepe7ppR7Eb7RHeGzLgx0gGF7TT3B5SEQmIaEx6HpTwVjlA+PmS7d9bZ8SGSwt6GQtikA
	Xzu2sBPBNk2RmrepSnWZh9noGJkdMNH2/D8IlSNgtJ/1xSCBPX35vZFepvUlsmbDROiD67XuQ8s
	nKZsjq8IttOfAu8z4ER1d2ihNQHhXKvDOKUFalGrAFtRgOxv8fX4ClDiS4XJhVUTnWrzFdr2ZZA
	l39IvnPNO6g5QPD/fMCzCBKikiQ0N1Ywe4kncZCbuDTMsM7AIv+4dd7bcgJEOwe9pg7j+nY704m
	dapTuM07i1u+Vd
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173070285a.38.1796370288764;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173068685a.38.1796370288338;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm149518755e9.2.2026.12.03.23.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:44:47 -0800 (PST)
Message-ID: <39aeddf4-53b5-4057-beec-11d3ef4b1d94@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:44:47 +0200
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
Subject: Re: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: rl5o6wWbV8EsKLqFJ3zGlVgbxg_g7P8S
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b126f71 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bA9NzkR54MekYop0FngA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfXzS5M8iA6+Umb
 k4O4VhrhRdoOiILQu7HSO4R5ywwzrNsRxHH1EQKLZCT/ViaxGFfMXmUnKUIe39lt1EaDpDMqrmp
 YbsEtRuAVOLLJgYjF+SyjZJBjqlQv88xcKYw4myvljEStABss5OZ3PyuQDUhfcuq8yCo+8bx9p3
 4yAcFJP2H/ljM0K1lRuF3bJOK5MlkeqbQHMxBmlRJZOBXOkaENd3KMUCVePuRuF2x1cz4oxAlNT
 +IZA4jlhUn9L6d2YNKLDL+rOxZtcSj8PdiSofw0SXT3EfCT7nLzy4g63gKj0NAWh4eAlimpH0Go
 0EWd8ljcKsCE/lcj3suoB3YH5sVVDR3CoSyPIEfd88tFIyaQl/qGwnDPTb3rA6IYSdk6tR4uJA+
 nO+CJ8jqBeASTJchOtZF+clz8KXhGltAU3rrhUKGaMqabyql0Nvq/w6OWYAwuX/sq5sqYI/C0X6
 V4e3YrmKYwuqpSrw9Hw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX/oR7rgkCO5M2
 cCDQ+BWKTvr5gp2dOcd8XRY5kUeqK3Eo7NsnDNcaloNbStcyBs4L4cfKsVR6KGPUm5GKPBbcebt
 kRnFd4t/HenYdRnRHzHD/+kzOAy2jnQ=
X-Proofpoint-GUID: rl5o6wWbV8EsKLqFJ3zGlVgbxg_g7P8S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040030

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> The RDI timestamp enable and strobe select bits are programmed at fixed
> positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
> narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
> 8300 the current values therefore land on unrelated fields of RDI_CFG0
> and the timestamp latch is never armed.
> 
> Pick the register and the bit positions per SoC, and program them with a
> read-modify-write of their own rather than folding them into the
> RDI_CFG0 value, which is where they no longer necessarily belong.
> 
> No functional change on the SoCs that keep the controls in RDI_CFG0.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
>  1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> @@ -80,8 +80,6 @@
>  #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  					(0x300 + 0x100 * (rdi)) :\
>  					(0x500 + 0x100 * (rdi)))
> -#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
> -#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
>  #define		RDI_CFG0_DECODE_FORMAT		12
>  #define		RDI_CFG0_DT			16
>  #define		RDI_CFG0_VC			22
> @@ -103,6 +101,17 @@
>  #define		RDI_CFG1_PIX_STORE		BIT(10)
>  #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
>  
> +/*
> + * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
> + * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
> + * of [9:8].
> + */
> +#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
> +						CSID_RDI_CFG1(rdi) :\
> +						CSID_RDI_CFG0(rdi))
> +#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
> +#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
> +
>  #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  							(0x348 + 0x100 * (rdi)) :\
>  							(0x548 + 0x100 * (rdi)))
> @@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  	 */
>  	u8 dt_id = port & 0x03;
>  
> -	val = RDI_CFG0_TIMESTAMP_EN;
> -	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
>  	/* note: for non-RDI path, this should be format->decode_format */
> -	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
> +	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
>  	val |= vc << RDI_CFG0_VC;
>  	val |= format->data_type << RDI_CFG0_DT;
>  	val |= dt_id << RDI_CFG0_DT_ID;
> @@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  
>  	writel(val, csid->base + CSID_RDI_CFG1(port));
>  
> +	/* Arm the SOF timestamp latch, whichever register holds its controls */
> +	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +	val |= RDI_CFG_TIMESTAMP_EN;
> +	val |= RDI_CFG_TIMESTAMP_STB_SEL;
> +	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +
>  	val = 0;
>  	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));

Although i am not a fan of having all of those define wit is_lite IS_CSID etc. 
It makes code difficult to track. But that is my opinion.

That is not what this change introduces i am just noting. Appart from that:

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji



>  
> 

