Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500421;
	b=4Wn1LdWGLj3vKW8k30OwXaGK3qJT9OwexJjFFy8W2lT4JPztopwOckl++7ZYVVxgcdSm
	 zTfxHKEZjleBFLy/jWisgHzLnmoftkQSEh5N8IKUsiv2r8N90nBsE0CCT5GWC4iQSYXin
	 iPP7btKwWPDZ8QlrJzXHJ/3X4ogzRR4LaRKfJIV4lBw5W9o2Ij8Dkis3fK4dxVzOMz+vh
	 rqo3ZVRjhUVrShTgcjqezgj3VfVvoUusgJCYOSHFEIm4cz9oafTMMCIx7l3s2Sx9VJVyw
	 GGzcpgk5qD/Wr+/ISIeIyfZOzd/ScMnhTChRAy0z/DVY8tzqhsYppBBEgYNsOO5DKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
	b=CBGDNYCTKrVg40QZLrNFuISSWBEbob2T4oNH7uidkmRwfExBgETMWRdHG2pf9b/CYPNB
	 hsahm4WGRMhXtT5KiCi0ZD466qLvlBiAQ0p5qoj2Lh9XvQQRlOxg4J9eatNDRHyfhWb4u
	 eYMiybxZlF9dxhYorKIbCg76P+Oxo9aJybXnymj0HVT4+rVvWhBtT1Wv3J39OARWnuVC0
	 gMYf13XzRakbqSz2/blTsRYPhVwNIHdtt7ECAaZhS8Vv9EJbfdBuxjjefBLnoiKUWFtAm
	 MKzavZ3gmOb7A69q4nji4ea1YuC1HJsfZirFHpOqH8ShIX7y3v1ks+d51CwWWfszKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOrvdPI4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="M/NXVpO/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF59606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOrvdPI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/NXVpO/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cFGO2944122
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=; b=cOrvdPI4l1PqyknG
	WiPd99qDPv+3vxgO5oEkklf3OqBGEr+AiM5ZLd97oNLP0bGLHyeutQZdxRekVBz5
	ggSV6XykHAP+nCGdBWMZ4FJW+EcrTD4qEVxKTIr9aAnA3m5gLmbc37gOu9yWNvWm
	hwniMpXFXXVoNb5IibAj77YknI2/pP/Y0Dl0+ooW7sVb1oTMJyV/EvDb5ukTHxOy
	aqzai9/ypRMBWvPS/TPAwLJD6daVlNcvgaW+f+2Oqpc1It69ER0J0Ll+FX6dR0MW
	opxQXCeTuIpk2A+ocwgeeiVbEFH71sFhyNBPvGkl/bq3QT4UZ5vlEycvOGyhrCBf
	wq931A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghe8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1562361cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500419; x=1798105219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
        b=M/NXVpO/4qEWGaPP3Slex8cd9TrcKYZ0SKQW4JQlQ97Uo3MYrHKv0KCiTXoIgvNy7i
         ejfJCIsNBU9LrYaswaIcWmn+Ov8IL5Wu6AjoDDl1+MgNsH4+Nj3480jJLTcZ2A2xD2qs
         ZzhOdnQ0QXB0xpALC1lIdfj1MEGx6W3EDSlZckirjCcltJUvLusvIZyPkB3N7tD6Lj25
         VNrMefBpOmLMc1lQytB4f/FOg0NXAkeTaeNs8DKrBEeQwnjiFK8IWqkLwrRx9eF99sL+
         xynbz7OcGd5i62XzvQ8ERAYVLVdPSeIIZK6Wchw6aL03dGp1VDzGoNJONlIdr3Z1CANJ
         Jsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500419; x=1798105219;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PWVC8OwVl6JjlEpcxMxqkf252K2dce9aIDXyVWpZtM=;
        b=Ngqc3BUG4addwaGSZh/4mnH9+xUST1DsnIJRdlBzY+LCbbPswBvNQKJMTSgFfJ0FHX
         kWAgJraN2hiUHI0MiDuWwTRbHoCFsZ0aaXYH1/PMQRyEEdJYxpxNMy5TtTbJxhwuwCN+
         dSIKKYDn65cVSLOgrRub+k8QtGRqUnZNvmLToWSI9umYNYX2Z34RzDrN2+YZigGA/BHj
         gu5CKsBvOHCuHNSLoBdCe7DMaLyyhxc6xlWFIkmPdss/x6DHuQi6FJWDc9UmFpkFG4WC
         iQcmzY9zKmoXfTgI1wp5PgGIYcZczUyIyrGFfGuOnBQSS55LPdgeU5vTrbUtOYCIDzeA
         FVkA==
X-Gm-Message-State: AB4q+uGu5rUaqlyMzWuMQ8lkbB74h/7gQ2LOHzl6MkeCZWIcJvGRKrGu
	Oy8Dh9+S7VfEXJwcWm8pjLSr+F45jlO6Xk+mc+pPd4fnr+/b1sjLGy1iSOjKZ1VaU2oAfSa+gR6
	xdZ7vEsY1uDdpNI0h2R/bSw57xRddsYo0aC+CzxlKyb7nm8/nFwJgvOckBmQmLn9mHL+Z
X-Gm-Gg: AZFdTZdlyGqAXidc4N58lhSZxglQ+zJNN/6KNL5Fja8uTNfQQkGPzJzGHzt4XA6YQAa
	Qwa6pg+n8F3ZIKtlRB4Qu68SFLdDPzQhq5MTca32RXY3WER1CpAMN1Woo2jyjjcX7Zi4JkpR2mG
	F/AgoAmVb3DyHeMeQQyl4v+v4I9hDVBnJgZucihO7R/2umsKiuPFNtfxUQrMeTJytaYDMFnCNhs
	1whE5+MI6PrkVbVp/MVtJT+rxaHU31zSCL5qyYc5b+ihYG4i07FNOn2d7BtcFlc1O7zpdc61gqi
	YltGvePGDluQvPOl6R2H1hSbAGqxREoG9HlXACfUxOYPTmOraz5AogYATVP52l5WML8qNYcMkiI
	YXTtRelFPvNIZq4+CebqL4yYFQETDaKRFf807XppAxnmNp9GdsZyH4NKUiOlAcYe+uR6tDqPb/v
	cFjzGulQ==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr16924341cf.2.1797500418828;
        Thu, 17 Dec 2026 01:40:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr16924071cf.2.1797500418298;
        Thu, 17 Dec 2026 01:40:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm27884966b.58.2026.12.17.01.40.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:40:17 -0800 (PST)
Message-ID: <483fa7f1-61b6-4014-b2c9-32b0ef882636@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:40:16 +0100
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
Subject: Re: [PATCH RESEND v3 6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b
 LEDs
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-7-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-7-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JsAwou2gZoKPEjHuFTCTHm6e9VdZFl3r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX+NMJUo3EzumW
 Qfxqz+6ZDIPu5SpYmW4WSXHEpHdK78W0cpoEJjQj2B5Gb2IlHD6H6uQyFQZ7PWlqeaHww/zHW3z
 bH++jK0vvAC/rYGlisrtI1GDatmd6DMMEAvXZLrt3v9MEwqCay53Ka8bLsnwz56DbeeJKN6YLdu
 xxji6icXRvcMvu5Q9Tz7fWpVCVRbVLluRckMomoE/XKIsdIPpxDmagHdI9OfmECml6CEP6AsFUq
 UFQpdaruCFvy+p9VQKqnUg+bZREOzM13z6jPefsH7BLy3doNkp3jJlCEVQk8zjglIeeq2XMZ/bU
 auraxeWuCcQLPTJDW7sITtxJjLx2Lh6mj/VKp8NwHeMu2nwg0I8jNcA7vYoWZmTgZbdAnFko9Wo
 ZfyhtCQAryD0JvIVyEZcG4NhIICZN2NPOFLGYgKoS9ZlZMwQb5Gy35xCHv/i20+om51hzIGAMUQ
 ZV/yQ4y7y0TrQgdXErQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX0CZvG6NhpXU/
 w6zMUSvdghs4Xn2csS5Biu6H2fbqA5yD0XVNdNVGwh4RJYEfmV5NOh36hn/kZPwz6xusSj4NN25
 GLXiLvkltVuoxy6mdvuCFmlOkCTlSF4=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23ae03 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=CPBvV9PWOSybyMQt19YA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: JsAwou2gZoKPEjHuFTCTHm6e9VdZFl3r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> There are 2 LEDs controlled by PM8150b on sm8250-hdk
> which are not added in the dts file.
> The LED1 is for heartbeat indicator,
> the LED2 is for wifi activity.
> 
> Enable the LED controller of PM8150b,
> add the LED nodes with proper triggers into it.
> 
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
