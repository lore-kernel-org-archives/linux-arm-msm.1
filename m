Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985361;
	b=qJVoXinORS+rG5cJ9e4W0Vv2hNY0eBD68p5hHaebxVpVwlM1fnfzHrBNp6LHITxwxzjL
	 nCTEoyl0E5UkjZ4dVv3e9sx9AZiCrs2oyueKUFkfQjgHtl4frt5xP4S5BnpRejwNx3yEp
	 Fhv+i5PvX/VqkJONIm0pPB73GzCGZULeViD94/l2vpYpKmasl6Xi0ERA2WpHk3JQJYaL6
	 AOfEWqB3HbH5y4w9vvLFj4ppaQU96r5hxYurLJ+DwtzIWVr4y7VWA6hvJhuZ+aDErn9eD
	 Lj+FYmjgM9fp9Jd/hdjAalGgYoHbPPAb3LCDu2Mm5YQ5NxWL14arf6qIXCHZBuyDNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
	b=w7tEkIqE1Q1v0P0M9QZsv5+nqo247726YE1eSIFXTyMrcLLLBpiA22mThA/gIlUDxgyb
	 CnydtyfMp1Ul8fOSkIJ4Gx0zDQQzwxThnycLW6832Q+5gqhpnCxeGdzR8U3dLpBN2G1Bo
	 8Ey1+D8DALvc8movNr4BcKfkr3mHG01yFkr8vNqMWr/28IomqmBYbUbDflsQGYfIAl3nh
	 X9BVGJkYAUrRzMefHaOJetegOA/sSV9nOi5SgOMdn5dSjpCCfsozC7T9LFBMIMvZMpg96
	 o9j8rcVgF6QT2S/8ryBtQRTLP6+ZXuCh9/7DW84WzKg0e6Ws+jUR4/1vrRubnnzt87w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJ0F8ULD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hE6l703b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B311606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B311606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJ0F8ULD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hE6l703b
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBx51473799
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=; b=oJ0F8ULDG0CkU17e
	E/GBF0yC/CBljMMw23aYc5OgXlssVpMIxOBRa/5wLAsPwYeweXXy6O1S7UtzhWyn
	YyJkkwQylHaNYJVR0YqrbhQcaLIIsv8cAIK0QlnAB+yeuxO71GCKifZS9JAzoJaZ
	InsgvN4qmxTI9HI0g9uqpb8H8jZBLzNYf16qoBZoBlcqZlLvaQsYXXC62oee8Hk1
	qZyJ3I0PRoSa9nuoBIfOgWD6Rrz4Yt+onMOUS3U7zW/EW74w+fSvpklw40Kk/BEL
	S4bIFDTYO2HZvGDU9Eax4Bm7y0vFWkGyKEp+5pYxv3IyeBV9Z7ZzeOzQXh/rxGcO
	eAuADg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0w6s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:36:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so1983341cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985360; x=1797590160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
        b=hE6l703bUfMgyUil7yoqsPU3BVrrY4bnCdZjzPeTvY9msu/sgIrnmSYRqh+L4xk8cw
         1TkM7/wGdrlhWTMInZHBzsFApZLq+lhN9K6Uk8YmIbyg6PrUd0bkqOhsUQfJpAxa03MA
         XIvONxk/eatYMQ6P43SxwaF9pnMf8KcxbvQqngoIDXFiW8tt/hPDEhiQcbdILAP4vekJ
         tsqyo4GIdXo7eP+iSx3GliBIF83RCK/4XcZCH3IxPC18zdV9mShn5DLe3j/nZAIKIOKf
         JjCrp0uCsKJrSHoGxvKrR2M3YKq1SlnjIEJJxrfg3ZFspcb7CqAL6obNM04zBfEH6Bmz
         ev7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985360; x=1797590160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
        b=IiZQ6oUo0tG+jzNsIPN2D47qqXIFxQgBTXWZYFvLPCIeSfVF82+GOh1InKE2WEdJGq
         Ceq6fDRheU9TFuSxP2ZdMtdgLlopT6SsqkOT2/y09OsGUAbG35fuPIIbiLpV6CxNCCn+
         oVSNl56U6t65DeDoUm3gep5yqZaqU5UX5ftIzW4gyhy9xQCn6MBH6VIjawZbvzOO6xCW
         DsGLklmyAfXapBvld5KC23cHuz37WocYCiapL0zFFB73zDxpmvglKBpjUYITQxSnD4CJ
         QI/I6ABnSH+SxvqoYNEJZmYpdRbGIbwDidGQnxzg3fXlR6s7/zrrMTHCC7WxSy3XvKLo
         lGUw==
X-Forwarded-Encrypted: i=1; AL+hErG/38xKp4c3/gctkqtPY3FlsI5/0H2211vIU8ecK2n9zzvqlTFofs1jwQ5ZKTjx3I1x03Iwgps81ZENL7pR@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZlfZVr5RoIiShT4rQtqyXfzflxWxSsdgB5HninDLc12BCY2Qb
	OeSm1tjikKdoExgnEnkASIC1NskiYwl8o9PMwZpz8mCQGAPgHHzRSLuPLD4S9iBHNFRPjFuIrJL
	O115ORolxJBpvAjgeuwv9eNAs+AbGE6ffdW0COW7hwqZOWYwp/JyW9r3G7RnBbgW2ssyl
X-Gm-Gg: AZFdTZcTOw4mO5yUTYeSUm3HuZfrEZ7PKWJe+U5Hf0WWuyl8Mlsq3L1iUKnvWh1Kf4v
	l5ggJRwV9oZLicpiJJ7GoW9fmC0bme0ZxWGU26A4idDwxMBPrFjlEmWC2/aunKl7pepcg1Q+L1C
	BIrIcHoU3DBoUjCyoZucqnUGR9TGz50wl3WIuEW5ES2vxa/HhBU2s9a4JfuVa7TqNEy9qoMSEH+
	puGrK/+SIELEtsLPGGN28isKpLyLH13t7bIfqEyGgQj/EtKK0Euw81ayfZcGod2JE6QqvsN1l98
	ripB6obBVSWdq3WFcyf4t5etF4x/1m5qr1ixpqaBlv1vfP5n5AtsM3a66PMrDBUj7vZDhSoOxLZ
	90VjjruL2VnP47dW8yHStyiX05GSqT4AAjCv07+EaAtVmCpEkuEaa3e679MzfLk2iV87t6u4=
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e9900e9ccmr41662591cf.2.1796985359661;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e9900e9ccmr41662101cf.2.1796985359120;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab17ffsm65474366b.60.2026.12.11.02.35.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:58 -0800 (PST)
Message-ID: <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:56 +0100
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
Subject: Re: [PATCH v6 2/3] drm/msm/mdss: reset all block resets described in
 DT
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX/E3X5FmevQtN
 bGeu7Cr6RN1z3bzHi+tS53uhgg9sLBgp+eAqVAJl1djwH6QdqC0NuGi7nTtqbire5e84LvkLNMO
 0pOCt5UAqL6Sfa6stnFYk1BYI/GquJE=
X-Proofpoint-ORIG-GUID: k4gCVjUzkzRv57NpkoiOckfKa6NtV__y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX+v8mt3MXOuA1
 TCEDCuqgUhVBWqjYsIef32PodzlmBCDtO1ZgCRa3xD42NhvJ0tDcLHXlZ9WS1eQU34RwRxtu3Ax
 whtIlNavPRPDHkgrel4ooMu1OpU3A4Wu8C38ERujnzkheBMlcQWUINKAm8UaQDISETlyDo6+92W
 ilS9hVVsWgDNEA+OrJ5NOEu0Vbpp51Orqauxw2WbtcUomQKjkNrOrfeGy+6XWjZfumHFuoc4OxQ
 CzD7QOqTcJAUzBP2rgg4H7otrz3F8Cck4kKfy0WcXc+E8MvMsW94fOux50B7wHDLPiUAWH+YwNC
 0Nt54Pf36YT3/zkzkhPNjpSvLJ7WgVkKmoKBAEjLpkwb8h2l5+lyVd+qX66r97kE9srPGxVtuLH
 TnTTpZDwN5TmgbJHvt9ozkKxVrmQIDacUC13kyGjxJTQ4FnOaxO3Pq8UqCM4D/uUHL0+QqlDP/K
 n++HElyJue1T72wVbXA==
X-Proofpoint-GUID: k4gCVjUzkzRv57NpkoiOckfKa6NtV__y
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bd210 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ktYMdJksJXWZzcRxaeoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> msm_mdss_reset() acquires only the first reset listed in the MDSS
> device node.  Platforms can describe more than one MDSS block reset: on
> SM8750 the second one, DISP_CC_MDSS_CORE_INT2_BCR, belongs to the second
> MDSS core domain that dispcc describes with its own GDSC
> (mdss_int2_gdsc) and its own clock family (disp_cc_mdss_mdp1_clk,
> disp_cc_mdss_ahb1_clk, ...), and it is left out of reset when the
> bootloader hands over with the display block still running.
> 
> Switch to the reset control array API so that every reset listed in the
> device node is asserted and released as one group.  Devices without a
> reset in DT are unaffected, and for devices describing a single reset
> the assert/deassert sequence is unchanged.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
> index 9087c4b290dba..84b8b4bc9b119 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -310,7 +310,8 @@ static int msm_mdss_reset(struct device *dev)
>  {
>  	struct reset_control *reset;
>  
> -	reset = reset_control_get_optional_exclusive(dev, NULL);
> +	reset = devm_reset_control_array_get(dev,
> +					     RESET_CONTROL_OPTIONAL_EXCLUSIVE);

Feel free to unbreak this line

Konrad
