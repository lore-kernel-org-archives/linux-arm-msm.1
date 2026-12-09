Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834923;
	b=aHrMAPM24rKsXXaM5GReQ30v+i8MbAGeiNGdaaiNS3uhk2QJBAagjEFqyj9edN2C3no8
	 eKv3bamy7wwAt1dMO3IhN3SMX/okP1QNLOaauhI4FOWj4fV/WElv36tqqV817mOp0uUca
	 Q3ceGuog8BJijgMf3zqinlNOTaXTCboHR5BkCa0mooa9owyH0rnMX/QNAFTtjxGy1H+Il
	 HTJFP23E4k61dkBbp8U4yamG1Ea9gXO2aLiXtQoT5zT+iHXEWwvLZIF998ogb7ylztfaD
	 RJJ97KfmgJJllcY5mtixAg5/YYKIkllKlpbExvW/izz6uEAGGLkDgNtjGi5G7qXO0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tbOPp5X9ef+fLWlkLjxIHR7b0HUpqy28rzUq/a8SfsM=;
	b=HqPF1Uvkio3p4AEhVdnQPvxpPonqYiY9H9E/pH0MXiw3g2L/MK3kWmt/RHf1yiuaTAnm
	 K5WjRApi9b+ltkgiVaydxSQhfQvv68cTQE5Xzs95tLU4C7U4HuqVFSWOpykkpfcj9iCOX
	 gVeLrPuqHM0Id+ouj6X0MzDolLUOGApgyOgpni7VeHt5eEOt+SH5pOj1SJ+xSUFzW5lm6
	 C6d/mwYNkiSzLYj6okYDS5PpoQsLuMCZQ7dwmHy8KeyrdDyurpn2H7nqQMmkKrAlwRzSR
	 /zX1nYz3RIb5cxJOor1mAZqz1Z9aM0x3CEpJZBRS5nsVZ+W3kCyeZA9bEo7/YxosuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YInbSc5E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=apL3swCY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9CC606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YInbSc5E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=apL3swCY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fg01G3018315
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:48:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tbOPp5X9ef+fLWlkLjxIHR7b0HUpqy28rzUq/a8SfsM=; b=YInbSc5EFtGy0L6B
	2eR1iYZqCISASaOcd8kHzCMCs1fDU3bYfrrCqgxEH1qzvOjlfKm85IfF9eAFDZ2+
	C3tQgxr+wa6iPMjp+dN8qQ+ETzcntHr29cfrfQ10i8AdQ0ufKMw1ik3jnqbW0IJe
	t1la+PrfvdjxJbEGK2aAPf0lb3KV9Y2mAtWDfPBSAIb/NmktKUMJYomKTOWlPGel
	BW6dcghk9PbE1XUbicWH8o8aU+vXJ7D/GsfxpCRYx0BDdsTZS45OCvxVTjwK5d4+
	JTSiSCRsaQKCsTe5zXKIEiDdXQIKKGWQv23zOXy2FnuOfJFurI7oAjgNQV2p8W2Y
	SypgIw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amjc0f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:48:41 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02539bed9so69806e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796834920; x=1797439720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tbOPp5X9ef+fLWlkLjxIHR7b0HUpqy28rzUq/a8SfsM=;
        b=apL3swCY/TJAmuDCMn0aOMFWPhpRvecpGG+2bf2L9hi7xJAG3UxG6K0C5MDV4BLUnF
         C1IzCcbbsXOBVNxNDdqtbAlfVRrecGFhlf8a+PkDZnFE9MNFvhuovjOXh4GfcF+eGG3R
         lcYR3NsMmK1ZbQV4K8LlywGBdf0Bf6VFfhY5QIh+zMo4J05DP6SsH1FVna6WYkaO4uDi
         3z44rTXx3kD6x1t70EZ7GRDlGXZ0Ytz2DBZ15IexDxru8frygOSyQ/iXSOkiJAKDDJUU
         foDDe0PhZpSSfb3o4FpWBeeRp1wrjPYFz0lwXuaRDrQ8fHE7yNIlN+mc1N6oXBKoTgVW
         y/gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834920; x=1797439720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbOPp5X9ef+fLWlkLjxIHR7b0HUpqy28rzUq/a8SfsM=;
        b=Bi9NKx6O+RHIAudF1Luplqy4d5OgabVBm1SriC40If0l4t6zdOA1ukpMpPFbFTRVA8
         KLOvOW5XO60q7UsY2lYlWlOAsxgN1gp8Pi/FKi8anOEhi//uc9H7vO3XLBwJIRXqRXWn
         9KszvkkyCtQkVb0rkYy7dQCa59quUg6CntFfRltOTfM7Eo4OG3umnhhwg6qict7tJE9G
         ndexe0eY9xbuj6519w6fAsXbtb5X6gOyrfh6FfVgZ1tTHZILckj5iRoL8ki9w0SkPCqv
         J7Vu2+RKwtKJV2W/IU4FW4rbKCcZxzxh94DgX3O9gRaoeSwsm4Tgpf8NGH5flEF9LA98
         9ScQ==
X-Forwarded-Encrypted: i=1; AL+hErGgbfBEuc2DNR+V+gfkYgx86BvdFd6sU3BFUcQekv6MOOduimM6hAP+wpE/948TrnP3xlid+2Guh45yaQ3/@vger.kernel.org
X-Gm-Message-State: AB4q+uHgywG/zU87C42m1XWxOzShgh+Cpzp0WQAN/MmNmp0D1aeWwyGC
	Db0uMtQU3d8ZP3emQlHtGAY2ZmCpMFdGqcdqUaa4RApTF/+9maLJI4Hfo2COx4Aj6szRpDhMAtd
	uq8LF6xEOPGfgaX4bPT3DE4cVTCHT0f3V1IyilswoGw3uhobkHVH75LzZlvq7TLqeH4As
X-Gm-Gg: AZFdTZepNR+9WTF9xoaUid/r38HmBKzlJ3YatfS/F9TxRbRg7ss12JyFSIecTfLV6Mm
	K+4iElkntdd9jWV38SQ6OELpE/BdKFxdBNVvFg/9lJDeZL6phlsxkfju8d/2pp+pl9wnQ3sBinD
	CD4gc1TPJsoDRvuSqOPuIMeJ/Lk/HKALnnulROqAK8SHCKEzkzlVDi52/6TwJFEzQMCkrlwlvlx
	fgGz5VnkwQ6K5Nh9Q+XByzZrCQM9yVu9GVDPbwBVM7LuBjERYphyhAfYmumgJAhZk2JTHEG/j+8
	fTob2HYEkgYT01bn6FmxZzEWO70zYGGhvPgQtgqJbmm2DcWc301R/PbXXxL4wJr9RrwQZHlq383
	STSorTu0Cx8JZ1+zRqMLub7o4HeBFqmmtQLzgqFBXeP6eXgJXwb2ROHECwaJQTyQqLZP4fg==
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr1027005e0c.5.1796834920233;
        Wed, 09 Dec 2026 08:48:40 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr1026953e0c.5.1796834919729;
        Wed, 09 Dec 2026 08:48:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d484sm95266366b.68.2026.12.09.08.48.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:48:38 -0800 (PST)
Message-ID: <2d353c3a-b656-49e0-b3ac-85c1ed7a515a@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:48:37 +0100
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
Subject: Re: [PATCH RFC 1/2] firmware: qcom: Introduce qcom_secure_log
 interface to display QTEE logs
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
 <20261202-qcom_secure_log_rfc-v1-1-9eaf98f14605@oss.qualcomm.com>
 <f961a479-0ea9-4224-b76f-32e3b5950457@oss.qualcomm.com>
 <b6e70073-4124-4da8-b85d-a08e136916ff@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <b6e70073-4124-4da8-b85d-a08e136916ff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: oMcK8zGeUg1XPqhitOcUrjTXJ3rn7gg3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX2jreCUi1ZZSY
 mwrA6366xmxzy6oRTRlU+47Mh7HYrZFoPSNF/lw8aZE4m+e+yWOmTTJsFjsZXofXKJFw8KRhIBt
 7VSa8Xk0iGJhxmp/3GbABQkcTobXbJ29oOQYyUN/blPGFEOvZT2Q9N6qBlNqaoswsXh0gAdhaLx
 UVlq1zldP0v00nvitgOAeWIiCkbwUDDiQNHwNXwf8HCOYN5RD4R9iYMpjmsqLYXsKMj9a//Hjtn
 xNV4+ltsi/n176y/FlJSJVVSVTkd69NdVWF1jsE1ohDPTsihe1b2tWtgeeTG3ZqAnCFb96dwEuy
 3w95a/Dg2h+xNvvCbMK8kPvRvvaZMFo1pSl+eXgH//JwPigP1dvXMw8G4t+KW+k2m10t518xipt
 7Ku3eaMtf6Bmr56Dybsupn/SK4eOAnpvhdk9oHAn5M0hEqi9HrVDWTvP3oR87K8fMKfLrHp7sgu
 mophwi2towfgkXLoQrw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b198669 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=chLUPwXvEwdJdC5XRxIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-GUID: oMcK8zGeUg1XPqhitOcUrjTXJ3rn7gg3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MiBTYWx0ZWRfX/YPNqkpEQmn5
 tpuaDeUBhV3tmqlKWs3JI3buyTrN3NaNToc2yMRhA4StLLsemy7hhLq1Eds65fs9EG9RsyDErY1
 o6as53iLOTGDfHDNixMdyX/cFHwQVzQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090062

On 12/2/26 1:14 PM, Kuldeep Singh wrote:
> On 02-12-2026 14:40, Konrad Dybcio wrote:
>> On 12/1/26 11:33 PM, Kuldeep Singh wrote:
>>> Define an interface to basically map TZ diag ocimem physical address as
>>> per soc family and ioremap further to map region for userspace access.
>>> The ocimem address is roughly same over targets(few possible values
>>> only) and hence, maintaining machine compatible list and size for target
>>> family.
>>>
>>> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> +static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
>>> +	{
>>> +		.compatibles = qcom_secure_log_c125720,
>>> +		.imem_phys = 0x0c125720,
>>
>> We already define IMEM in the dt - just grab a reference to a subnode
>> of it (or better, bind the driver to it)
> 
> Ahh, I see base imem addr is mentioned and need to add subnode for
> tz-diag base ptr for all targets. I can understand what's needed here.
> Let me update. Thanks!!
> 
> Btw, can you please take a look at overall design mentioned in cover letter?
> I'll incorporate this piece.

I read through the cover letter, and my understanding is that there are
a number of ways where we acquire a ringbuffer that TZ wrote into:

 ┌────────────────────────────── header ──────────────────────────────┐
 │ ...                    +28: ring_off = R    +32: ring_len = L      │
 ├────────────────────────────────────────────────────────────────────┤
 │ R-8  │  R-4  │ producer position                                   │
 │ wrap │offset │                                                     │
 ├────────────────────────────────────────────────────────────────────┤
 │ R ───────────────── ring data, L bytes ─────────────────────────▶  │
 └────────────────────────────────────────────────────────────────────┘

meaning we only have to parse 2 trivial structs and should have
plaintext at the given address.. I don't see a need for a userspace
tool here, it only adds unnecessary friction.

Linux already supports a number of such log buffers (and unfortunately
Qualcomm is great at inventing new ones every week!), see e.g.

drivers/soc/qcom/
	pmic_pdcharger_ulog.c (closest conceptually)
	rpm_master_stats.c
	qcom_stats.c

Konrad
