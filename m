Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354759;
	b=mNFe95b94n2kGbwzltq2aaoytxvykBz6cJbeCdrnHnZaVHtQL2be7YhjHb1w3FSMtO7u
	 bFWX24do1tQvyFyexz7ELPSJyR1hTIywOaBNgxsbbsz5ZTXH5GlKh0MjpR5T5ZaI4wIi+
	 6e1hWzZ5ByyrBIBKpfG78SUNCEbTFRxjzJHb4kDX8sqLME+3w/0b9k3oQYOAfxZTotAPc
	 obklrdGS7rwyu8q9Mp/uon/5m1SUB+1LsGyWREkyj0XGTntv72kR1JTL3xRa7an1eGc7A
	 eYLIu6otHE1iSd/MUVtmYrCqqmUavH0M/xJl9RGnSbc75V5hvAnVQ7qcT/aYlJZjWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=;
	b=NkSWIMKdcIqNcpSReO1+T75ZtNcMxqZzSizwlCOsGl58eIJ2s0d8jEmFDRCIdDPBopiR
	 TjYGWMLcCePFL4y4YtUIDad2JqW7spOXN2dUO425ga5aQRm5p+AuTSVPvJRHFjH1kgb0v
	 b0bkCCNVt3Wdsk87t2fB8mOvwvtE6dNye4TfAl6Ta58jz0QQVxVxc+PZVS3W1nLJ2kgSS
	 TAK5doeVj7Xr+AZvYCnhxGPPfAiK7wSIJ3gQVlSMhZWZ7EQcFuSjBR+IkygzBbfLyAUtV
	 AYtsEljxPUzKbOG8WUUkiyYSRKhHk5Mnjx28ZGQSxQaFHJ9yd5eh123q0/36olzD75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IckwuZon;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdxeTZZt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2AB606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IckwuZon;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AdxeTZZt
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwYLE604504
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=; b=IckwuZonT84EUMwS
	Noz7tzFaorb7R7ZRqEt0+QK9AJbnKeFPyPMwLGp3voSLHeyjJw2v8hRH5ijo5T5w
	x8L1II+q8vZzbOMwMst3RQ+uRuTEClASKD25v7UzY9dPDG4Mv0uoyorAIGaBrJHv
	9urTsXLrayWSlcRTUfqmPuCmXcZEF7CC4txZzujeR0wJnZBq+vTb9t+ZRZWjK0dr
	oQOBoDWsj78OUCKi+QlP5WiER2VhKvkpBuvWIEIrSKh3uxJMHs2KWrUbDo7jnAaO
	NKDb2HJrO9wkB19av/bNvCeecyKbpcY4D0mYgeRYifp4+FCVK5TNVtSZfRw+Rspl
	xSTHQQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53gat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:12:37 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so657154b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354754; x=1797959554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=;
        b=AdxeTZZtwfaPwtpNf3O9I+GWlTHQClUo/1A3Ksu4ChdLX/6IXNqNXBTl+SQvaqSCK3
         EOccsXINEO7vG5VeAlXB7moZZ2WGERZpwnvCoXKobZZ6EYovfLqmdsTl131pDyOQ4pYY
         eEKx6JtRtV1GH70sGIQIjT+/XS1w0TB5DOotLZ/6ERHH6G3FMgLvI9ExcvEo9E7Q11li
         5BIx6yg6Wz8KTQj94ul6LrfTtKPPMhsJlQ5HWpTQY/1iIZhjdgf/JzMax+Y7+hErDwTb
         rZ+NhmUx3Br5tQ2RQ9FLlSYS9Utc7aZE/i2rVxg/d7z6DXs9LVFFkvWZ1NZucrgtuhRi
         SWTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354754; x=1797959554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=of7a/Yo1HsLlift+QI0EyyJYoW5DGsvCz+pZq/ANisM=;
        b=Pkcwtf4604SkkkqxN2EPoIFeSspkevy/UqVboOvw5iTpjwNA9KoZ546p96gxhlznp3
         iK8l8sGecDu2ZYrD0GNc0jcVua671rVZlQR0ExZ7cGmbA4jSEKHcrA2/FQWEPc3VtmIk
         lO43xXqZwesBN02boutHDxY5puOBzpgs/XJDbwX7shS4ULLAqnl5q4fsYyfhXF8rDmpg
         BB9A4pZQO+zPBcTuih/rJ20YM+/x2O1Ohr5lnR0OGfbR/XOnj8ew768oatuOBId+bK1F
         asS1edvnHktVTL5cud2Oowc4Oio0l2+NGZwMUIXSPaeXBPp21r0qRNERHh0iE0R5q/28
         Gb8g==
X-Gm-Message-State: AB4q+uEs+YbrQoKr5xL7Q0bI9jpLztcFp1U19vVT5sdZPznZEZu5Lmkt
	LfWUCF9sPWFeRYfWrAHXPOfpkGqtSQJ53T4VbwfPygaUlm+PjB6hdUU4Y/JmlRizAFvV1OunW8F
	psCKE2mK1ybLAwGy8Jh6GjN4xZwznc8EulZ03A+LE5AFSNumGEOozMc3t5VGMrXRqZOtR
X-Gm-Gg: AZFdTZdvZwZVz1Dxj9L0G3c01PfvMz50Bo/CXe+diGKRfIszO30xrLNh2A/C5xSoSgU
	RzlSR5+zro3wJEd6cgUP3HUMyahwrH8BQOYIabqTMaNBpMUNYJkva1HNKp9tn5isjaz4pczTTNh
	4/dNNHk8Fq6KECI8pUUHdQHI6h07C99Y/9HBKwWP3l/EOZEyP6MuWvbcU+ZEaUTBV3/tG3j8W3f
	gqZzMaX85sM3EMFHvi1SGV2Y3eI+iH6UZyEjC1+PiY02pcyKrbQfs4Tv7tFSyHpB4Weg0YRyyzI
	833BGuTBXmpXhIEqodDUqV0PXV1vBsLEGU1hCCO0+ZJOYPKXrJ8BcxahgUijLBJibbZYVrw1TGf
	XxhLNQkStU+s0N3BnUdqPCjCDJzC2UcmVnsxCot6CxPGt+E99jJdtuRisFhc65TEQjqmAKVC4
X-Received: by 2002:a05:6a00:3c95:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8ef4f8e39fcmr2300666b3a.41.1797354754121;
        Tue, 15 Dec 2026 09:12:34 -0800 (PST)
X-Received: by 2002:a05:6a00:3c95:b0:8e0:6a84:66f0 with SMTP id d2e1a72fcca58-8ef4f8e39fcmr2300651b3a.41.1797354753633;
        Tue, 15 Dec 2026 09:12:33 -0800 (PST)
Received: from [192.168.1.8] ([106.222.230.249])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm2662734b3a.14.2026.12.15.09.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:12:33 -0800 (PST)
Message-ID: <59f06212-0c49-4278-b114-b87c434bf4fd@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 22:42:27 +0530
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
Subject: Re: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on
 read
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
References: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b217505 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=f++Us0xmM+pDq51OIwjOMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=oBnpDz-cHthZ30pH3WsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/lb7A2wTVFha
 YxWwgER2I7N9L2Xk7gJdh9qVyVGeW/07gApjOK4DkYi3JxXYUb5zFLGs8sNTBFlLII3c9jdOuyx
 rjmHQ/lArizu3qmROIaWgwBOpvw9QyGXrX1CgTocLDVxmbzemCVLNCVwyTpZpXW2bTtvqIWwXRz
 h4TR2974RJT1KTd+aLhQ0boGD43xOPER7jxteBNDaXu5PSOtAMG1/mCCG+cMo+PYNrAUKnAbpp3
 0zO2KhBzNMD3wcCZIeE5bwF+BW++AiMF/amgAjC+MrmvVRfkRbFy6GcaSZHlSl1a3sXrM5maTC4
 cr5rBGAjaWcHq4ezwnPLFPDSgYIiUmUtQr6mvml1iwB4nroFMJmZsvgczs9Y1FhO6JClTziA0Rr
 AGpBblGNrDRgfJqq0nv+9CzhgiGVw//0TTHK0jNcR+oefQMMn5tMMf+IOuFTjWBuGKN7NzBmwE9
 A3IHvFLLANsbvGkbVRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4Z3YFKvBX9Rj
 rVd88KvYyiPEnijb8OVZpgg56Qs08RU7k1AJZzO4lLvQJ7m0O/lbwMx0vUy3YHFD6onVPdF6/U5
 aUNVIZ2QDLcHXMGIelH1f1NtpXtU/l8=
X-Proofpoint-ORIG-GUID: OgVvZosqtFQpfLXYGJHLmUjBSeTPrFxO
X-Proofpoint-GUID: OgVvZosqtFQpfLXYGJHLmUjBSeTPrFxO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068



On 12/15/2026 10:35 PM, Tyler Baker wrote:
> The Hawi GMU CX snapshot list ends with 0x20415-0x20416, which the
> downstream firmware access-protects. Reading them during a GPU state
> capture takes a synchronous external abort, so both the debugfs gpu
> file and the crash capture in recover_worker oops and the GPU never
> recovers from a hang.
> 
> Neither the KGSL gen8_11_0 list nor the Kaanapali list reads this
> pair, so drop it to match them.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> index c701b74173ba5..b17b3ba2f4ecb 100644
> --- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> +++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
> @@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
>  	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
>  	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
>  	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
> -	 0x20380, 0x20385, 0x20415, 0x20416,
> +	 0x20380, 0x20385,
>  	 UINT_MAX, UINT_MAX,
>  };
>  static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));'

https://lore.kernel.org/lkml/20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com/T/#m617da4131906dfcbe61dda5f1d9332a6999c4051

This fix is already posted here.

-Akhil.

