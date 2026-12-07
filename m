Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648074;
	b=z6EGeqcAuR4HajrMb8dmSHOKhSdMQELieuNR5tNL6O8gt+/psUBsfrugdCmJp28Gc68E
	 VQoBbbTAa/LARFC2BJOt3pg7JhTn+mz9bXahm3Q6qZf2Ofj9mSFY//FfdK3GHVKqQ0fFU
	 Nn+6GUqQz2s3dETIXQymdWmS3HD42QyNkaVsrRoKDwBT/ysEijlPwFy/yElXds4GFQ4M6
	 Vihf8GDNfMhQnrzB9Na0/zQBSW6/Q+P7S7AvpJGWmwbuLsFD5J2hLgLh9ZsZF93sep2Ji
	 R9SaFWMNLAEYy8abaspsVUbe7R74HOi4fvm+ZLvVEj/KmyKqmya25C5TkAXVHKowgGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
	b=ylCSF6KV321W8rIdHaS4NaRe57xqrjrPAeDaAp8Hj43bZwXpsGcFMry8G2PGl3ji461+
	 pmlDjmGmpD2+/rB3A4IfabhYMvuqX6DK95ZfwQHdKPxjdyFgx/uIjH0D8dSTXJIMN1Nic
	 u2cy6QTZEWBZvKSA/lIcYRo/Ih6V8kPj0VXOiqynaXymo2uUH58uhwrEfqpSbCfXxs21K
	 PbSN049kKrDBhYR1XJAVPPZoXQe0SNgDBvaPNURSw4Rx0zCnJ/W+QNFx/odrL++mQLHPS
	 YkMCKJ1I4MyLXqdu2xR42dhJB1mx0FBPRj57s6zgiBtW6Xbyek3Kp0TAedpzf6BgJ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VbgCl41f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJRFIlth;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A57606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VbgCl41f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jJRFIlth
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqa11527233
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:54:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=; b=VbgCl41f2tEBUoqz
	AXLKFaRVOOcw0iP6qeJ5SZRJz025fFcLslLMmepkNTxPlcYYc6/NXKMNe5WCjdlM
	K04wvnr5+TXa+YJFE1KGHcNJigcp6/6xFzguFFWIu4vZrhfmT5zpi/bqlrLXVZWt
	k0XZcnbzqLcbggi9xYO1XOZCJLpG2zW2U4IfeeJWP6aEs8k0mo8Pe9K/SCM3hPDw
	CfU1csk+5nylxei1HyY3OsTH8myYJTymIo6gBKiltJbz/zt54khqXu8LIQmt+3hG
	UnLQKFl0EZkhU3MDcaW8U0ze0G33F1tmf4DEOUXFBxLADUlUsiIHwXzeAW2BU0bm
	Z9PGNA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsgjye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:54:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55c4997063aso6431251cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796648072; x=1797252872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
        b=jJRFIlth1kMXkA36zo3f4dZtA2Azh7hvyWiWUY+kQfLBqekL+yqkBjcy/hK+5n4Z/P
         xszDzIIYWHepAQEU5iAmjdt9bTLaqlOCY3F3rj4ztcUpbuSApCzdDH5yOAhf2eEDnDVH
         UDtLT/4+A/KgGY8CANYKnSGnXsqwRnx4PCzyTUafZr2XFB/grjuqCzIBc3pVLudsVwNe
         NtMup0Fb48IGkZx+LeNlMe7EpcILYp+6M0H+x5nff0Q+sucu+PVDMGO06i3k24CT3ZaU
         OQYKMZAkEazNOLCPsvIu7zxm3VHL5WYaNN8YPuJRepG9OjGT4v6ApCEBVm0AmbV3lKGs
         YIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648072; x=1797252872;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fE9DkRhjfNhnsy/RUBWt/N9BE/PlRjdvIwjotZUcw50=;
        b=d9g5Ox++PaLI0CKSpN/gwSq/ntG7MA9DWGjObZPIYkficaUzWKKiM7yZE/fC8oaM75
         ZrRD7/D1apS3QqlwkuG8UwSEnQn4EeRPUnQ7A6B+zU/gRq4FiO+9yULFNKGTINA5Lf++
         RgU6xb34rG1iAkj4JNHqaUhFjwmesPoQ9/Z2cANHCyzEXNFXJ6wDnPsRfendorB/POlC
         rRyRTkn6KCXWqkDG7mlXreWxIFBlG8FLExPFfiyMjgmnBXGcEXsPV0nVCBUFgXaHjPKH
         Xo+DddM5Ju32e+24+hUlksJD4G6Q/HlrpXzXbWhgWPwKD7U8BOXWdrww2JT+wrpSM2CG
         kDrg==
X-Forwarded-Encrypted: i=1; AL+hErFtbCO/BSByNnaRuPVBsXLiY3vk9zktpJ5Uc6YGIT1EIAiOnai0wMuVrkvYcqq23IscrHD+5BjzNw58FwJU@vger.kernel.org
X-Gm-Message-State: APuU4Z9AGkeBO7vcOhQcD3VSPTYP6jGoJJgzpFWBfZMxbztbeCMI8SDA
	MNmPAiTSbMUuEtgfufrDua7MajM85jzD6ivQIz59487TBjk+WE7rdhPvOwTGeJdEfucRItEvZNP
	XefGj0zgTKRj1TgXE/qCKROZ9F6RBZmoYm4nWEGunhP8CneWlANmm8WCkJXKrlYDV+mWE
X-Gm-Gg: AZFdTZfiWkcZj9In+LVqdpu7tAw8Xytl/nHNz8NBkkCAIjyw6yzGVqrxsMF2L9RudBN
	R1V2j5ethVFIGi4e53M7Z7xTgwTWzoyLZ17dnOYzisMYOv1MH6uwVUnoOGY7qJaskgVF0PazdMY
	ZAapwQcQSYJacmjbScqkyFdItMl3lUIvpmI+rUcvNl1xZIie9v5dQToMZSDdTZHk5+pWZFKJpYj
	P7JUAHdq88b+uMo6C3uQ8u9fS0fCLnX9xf2jpstrlLAnh0Mkw+H/pkeL9ZcGdSygehfyteKlJvd
	R1AG7EWTQ1GppdxzBUYfj3IOSDgAYL9ZhVtpHzpZJ7eu2nN9XNUwq4V5wYr2bRbr8I2la418Mfb
	lFn2Utr4j4SxwLrGazlwe8kbKYuSKK8iKctVuZ0vRNx44YvhxA9VijS/UfkYeNlyACOkGYw==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr106430961cf.1.1796648071607;
        Mon, 07 Dec 2026 04:54:31 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr106430641cf.1.1796648071030;
        Mon, 07 Dec 2026 04:54:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9289sm416145766b.10.2026.12.07.04.54.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:54:30 -0800 (PST)
Message-ID: <047d0e9b-19a2-40e0-8761-ccfc016fbd74@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:54:28 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_sysmon: Free shutdown-ack IRQ before
 freeing sysmon
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: sibi.sankar@oss.qualcomm.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-remoteproc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127084449.2029868-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127084449.2029868-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXwcObUCo1/fqX
 g1ALtS5/uu5wkz3LJ43cCFDPTP2cmLnHwiAd5v9SwzYJZJF4U2o8KSCxrNU7lUNg2qS2H3O0kYz
 SSrMUzseGvNtuc1lguB3oGVAVwEuVxw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16ac88 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Xp7mfofeAdtwPRAwpkwA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: PF_NlxE7YQ3cy9b5T_WA0R0K_k3QUGUl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX763wPTztBZmr
 kKOWMOSW6EfspO+fGCR2WBVlAynXtCQSsNWjC3hKUhNrOPNpIcEVepIDfuyJFaDZMKHYvxXVa4P
 Y3IHswoUYl4WDOnW5nf/47fJV4BWuJ5bGc8qiJy68IGmjO/Je/oAucycf90shIFaC7G0Y4h5V/T
 L/vMN8aZUP6scp9H6QwB5kFApzo7r+VQDE0NKHVhBPzRG4cDT+n6zBBWG8W5ToWEd1aEyQfF3RM
 FONEh0iK+O1/m7R8q7jcM431Q2wH8pY8gu3jLhLaxl9xotoaFtZQJYqQH8OE3PEE8nPvMQdFXnH
 RnOGkJtSN7pkAKOWeiTt/6HTkskfbj4lMeIrMCEAp8CZt/VHDRD5ooB3jw0HUh1bP3Fh0wxDFK/
 7GByKWlILs6PeUl7v3qcOMUa3Az12BLV7NRkVTFqXe2ttyFjI3Aai+xCi6TRHcfJGOHm5wqwL0D
 UnJLxihVB3v7rA7hmnA==
X-Proofpoint-GUID: PF_NlxE7YQ3cy9b5T_WA0R0K_k3QUGUl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070041

On 11/27/26 9:44 AM, Gopikrishna Garmidi wrote:
> qcom_add_sysmon_subdev() requests the shutdown-ack interrupt with
> devm_request_threaded_irq() and passes the sysmon context as the handler
> data, but the context itself is released with a plain kfree() from
> qcom_remove_sysmon_subdev() and from the qmi_handle_init() error path.
> 
> A devm managed interrupt stays requested until the driver core releases
> the device resources, which happens after remove(). If the remote
> processor raises the shutdown-ack interrupt in that window,
> sysmon_shutdown_interrupt() runs on freed memory.
> 
> Free the interrupt explicitly before freeing the context in both places.
> 
> Fixes: 027045a6e2b7 ("remoteproc: qcom: Add shutdown-ack irq")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
