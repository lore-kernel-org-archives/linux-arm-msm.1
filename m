Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115361;
	b=Z4zrkl4axyI9lcXqBh9JHVsIEIkMTh8tc7yIsYicZmM++CGPQDdMaBZAbdc/ADr+rdAc
	 6REEgKuSCWMEfLeNyfxMXxvEcJ2o+F2svnFDRgBWHFM2WvTA66MWEktBHEVSDhlwaRIrR
	 NVoN5p6F35wwJAmTyqtiJRyyUH9/SdDVaiRypbVMYrJn9zXXk741xkSkLL3Uwzl89we0A
	 jADtcBIaOFR/XGFV1h7sJy4S25M7xjS+UrY0xKC10RmYGOVslUJGfrJwgjjXRboUUJOWO
	 kLDyX4kX01nkv2hQOCspH1XrTEa/pPaEezh8PHuvgxYUR/oJN+wCsVgfrhj/hTADx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
	b=jKMPB5xN9xT9xybX64nMA1nyKkU4hXr33e5gCPcJAWOEmge/7Nt2v0Tp1mdztXoCAcuv
	 mXmAmPUj31R50/mjhzm+6uL3WrX7Lp3n3NOh5XjxPRlJwxqxUeFQWJQvt8JNoDyb2sZc3
	 v/j/7JwXSNKFDfVOksUpmQ3W0FPOSCMj6httLB7guaU/05hFp2f1FgoYR351pFzl92erD
	 NhnwLwdghgCECD47N8o7ROgNFxVc4w/oQ06N1hHt4oh9/UxImlFbAfjdPRK3XSWiG2jh6
	 oIkTsI3waxeYPaKUaGlgORbXhNg3D261Qw95mXnp3QxAGSPBNzof2yaB0SieYOx6Fkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akplaa5c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8EE606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 08:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iSRNYLxs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=akplaa5c
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xlFm4156949
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 08:55:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=; b=iSRNYLxs2gieL55x
	hOlGY3QvyyHbpUM65v+e7JtTf7ul64S8ngye6ZWBH1BcrFS3Nh42mL+np3A8XQq8
	pepPBdrCOSPDypsKX3HOsMbvp50nzg1burv5FrEoF7oXsDetTYhJExSzIkF+2rCx
	p2z0QiMX9rCRoyZBqS1oZph7eemHw9ysftIUTraV3z/5NjOoSK+yfgvWREyn4p9L
	6ljMoUT7nAe7edgxulbzXJUDdBECf1Uv1aiaryoiR+REHAKkW7Fhy/NAcfzBou8X
	X80tmNF3wP87+Te6jFEBpAbZU2jI5NiTljEoLUmRHPt252bteYYC/Cm6I4qnP2RR
	IqJvfg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts13w2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:55:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so11400471eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115358; x=1796720158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=akplaa5crWhCw+Yc2mzsPpTygJek1U2Df03fXehob9Y7tECwiChqGqnPtmk/PiZw34
         vY/lBnmeR/P8H2b7Ke7dWlOnbgAhLSTYSet079Tp26yBXMhRuc+ZgNb2zSa9In9xls3p
         8A04B2Fg6teDj29aYAZZ/eGlDXxDNP92xQIAn8Y8E4Wy0Gw7mhcLgk9QWQS/Dji1Z1WI
         aGiT3uEXUxpCMjeGXCWlR3M1/VSu/zEHVvgmnjEgf8OJWfgInUT0BXjkZZ0mzOM78i7k
         y+4HoLh6iv44hPMxMP0Qjrb3/RnrqsNEKzUSt70glNy5ULZ7mkg/XKZ3TuYbFWak6U5w
         eFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115358; x=1796720158;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lTuGEUMxWbrxuzqC01ewCbe+DPeKQC0yVx1rmKMeK4=;
        b=ZKwqBPP3mv2eRrjjEinrH4g/srTQ4jJ3UknInutQ1kkhiUfBblDXfvhStvZu5wMjSr
         syFi8mXmYX5/xqtNTZ6KlyqMQb6RDJRGXmpbhk1meX1zw5YBOiOjlkHsoTKO3L9piB2X
         ffjW1mZPZpMglmVXbxRJk3mAOX+hT/mIyS31eimLhTRowqQF694IbnGjYBXKqDrfVYxC
         vzIVzvhsIYYlKGLZUpksq0WTpxTWgu+0qF5KPq3LIB3mgzIk9gAIzi5IC0FRG929+uTI
         0eikzMhc8xc3/sKjc5AJMGSel6wMmggHEy2k6aV2wAfQMmy+H/fztnUq4zgpQOmXwqwh
         qLmg==
X-Forwarded-Encrypted: i=1; AL+hErGzX8CQ+Rsx20aPiFU11Snj8lJzAgPs6d+P43+6Mblu+rV7oSlxU2XCEEDPL1FIfHAgHaEH6bJ2MeXzE4ZR@vger.kernel.org
X-Gm-Message-State: APuU4Z8TSpQG+pT52Vy9GK2zFSExEugyuVhCRsZioqVeZDd7i94dkFoI
	6kUJCfwlvqe5CIyqxA/THfsHJiFDaWzpnIADLE/SJmkts6WjvKNqj/FzGIlIp1ZI7/TZTM+h5cs
	d1GjWEwvv0H/1Zd/Cwvq7Uh2lhNyFU29HBgyBOA1lxis3pt4PfDAJ6q+J8NMketoRCkk3
X-Gm-Gg: AZFdTZcAtqtarZDjkWIqfvh0L6P9fVWEsYhTGj9yoZfp6ACPOUi86i1ky2clL+CwNed
	73j4BdggDZnUORxUFdGW9fO16LdP/Hmb44sQeCkeuUjGxhGfy+juIWST8ii0Zh6IgwNYCPGIUQo
	TJBY9uefQUaD8V8njEtE4Qi5rGJxUmOf4Kq1K+4yMQZ8C0RxzFQ4DYKLoqReXkJKadZ+BNgfD3n
	Un3MM+VcL7iiYXUMlTU73QNTWHqzyE0ECQj+7vuE6tslTD2r/cxOHYG2S0/D1DNppwdahLqABB0
	N9lxq+bejIjOJ92UeUktBac6ILr/2EunreFJ9LUX4teefobON8PW2SDyG2ZravjQnU7SNomaX05
	tkaS2qdjwjNDmu0whzRbp6RbuZ7yYbLBBpHd2LudIRR95xdiWHPCFcKzSWrV/B33n87NvTsOzQO
	tMk/4=
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167359eec.7.1796115358531;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
X-Received: by 2002:a05:7300:f797:b0:386:95e7:848c with SMTP id 5a478bee46e88-38695e79009mr32167345eec.7.1796115358040;
        Tue, 01 Dec 2026 00:55:58 -0800 (PST)
Received: from [10.204.100.41] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm101101329eec.16.2026.12.01.00.55.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:55:57 -0800 (PST)
Message-ID: <ae6f35d3-03e3-82d9-3645-6bfe4cdd065b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:25:51 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.8.0
Subject: Re: [PATCH v5 1/2] media: venus: hfi: disable IRQ before freeing HFI
 device
Content-Language: en-US
To: Myeonghun Pak <mhun512@gmail.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261023223635.3c895c4752c4-1-mhun512@gmail.com>
 <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
In-Reply-To: <20261023223635.3c895c4752c4-2-mhun512@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX5J2kCRVTBCzX
 +Qso/MZDSy3NX0JDOjgYe8R9I55I4oxMJigt4Atwzy8g+pabcJ1yaX+trr9uGpTN+SQ9Y2+CTU2
 0j1dDqjAEBP9ZCwIAS6Fvi+HFWhM+iE+mHVberezFbDfxf4HzrNXw8J5nsrfIf7I2r0e7PXvByA
 z1xzTmcW1ttE4bYzuAmnsmcj4/l5xt4+cunv9KhZsuB7CEUM41eZqFAnov04CIDukG/CXYROU0j
 msNZxEPbzBUI3hQgN+L6cQJNA1JwE7k0HabHQn9OCN3BPrfpCddDsqzWxfxqvfOVzr5m3UaSK6+
 D6s1uipetVgDvLaEJy2tie2+rI/lLtgd8mV2G1cG63m7TDYWAamWGlheX4BOHHYmSDma7LA0t37
 4BaryuZlhEnELhwyQgdnoPRak2z6YDp8ZfQ2adRrE/VtvHtmN791G8aH0V8PrTKMvCxPLNJ7RZl
 Sv+Me/NzOg4Xp7w8Z7w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX382ZGCgu6WvR
 iSG6TrevE6WjllS55VaFK8Ns23ENKbNpI9umQr5uU7dPWytjrgeNU5m7DwIQVh/I4SF9Y0Vnxzx
 7GUDxSswrHFEiuG+3PxCscA8mrq0WLM=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e8b9f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=oHauYeV7cRVRJoA7zsUA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 0OjeIpdbbAgYY83FeCu4FgFY3pmYn1vI
X-Proofpoint-GUID: 0OjeIpdbbAgYY83FeCu4FgFY3pmYn1vI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035


On 10/24/2026 8:10 AM, Myeonghun Pak wrote:
> venus_hfi_destroy() frees hdev and its interface queues before disabling
> the IRQ. A handler that already loaded core->priv can therefore access
> freed state even after core->priv is cleared.
>
> Move disable_irq() before clearing core->priv and releasing HFI state so
> both the hard and threaded handlers have completed before teardown.
>
> Fixes: d96d3f30c0f2 ("[media] media: venus: hfi: add Venus HFI files")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260612103333.5585D1F000E9@smtp.kernel.org/
> Cc: stable@vger.kernel.org
> Assisted-by: LLM

Checkpatch reports an error for the Assisted-by: LLM tag:

WARNING: Non-standard signature: Assisted-by:
#18:
Assisted-by: LLM
ERROR: Unrecognized email address: 'LLM'
#18:
Assisted-by: LLM
total: 1 errors, 1 warnings, 0 checks, 12 lines checked

> Co-developed-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Ijae Kim <ae878000@gmail.com>
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> ---
>  drivers/media/platform/qcom/venus/hfi_venus.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/qcom/venus/hfi_venus.c b/drivers/media/platform/qcom/venus/hfi_venus.c
> index bd82066bb6e77f68ac3fe1440a8b5429ad62a192..e7e4e78a186adaa7fd80deeb094ed53d54f27ba6 100644
> --- a/drivers/media/platform/qcom/venus/hfi_venus.c
> +++ b/drivers/media/platform/qcom/venus/hfi_venus.c
> @@ -1689,11 +1689,11 @@ void venus_hfi_destroy(struct venus_core *core)
>  {
>  	struct venus_hfi_device *hdev = to_hfi_priv(core);
>  
> +	disable_irq(core->irq);
>  	core->priv = NULL;
>  	venus_interface_queues_release(hdev);
>  	mutex_destroy(&hdev->lock);
>  	kfree(hdev);
> -	disable_irq(core->irq);
>  	core->ops = NULL;
>  }
>  
