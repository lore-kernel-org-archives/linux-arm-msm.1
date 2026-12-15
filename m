Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341668;
	b=gAs+SEKScBgcdGEEAYAVT3t43WjgXDUQnO0QhTLnKlJh5TUneuOhDyHxTM2KtL1ZD8U/
	 yheY0pd7+fAEM4jp964M02eBNbvCuRQZGrE3mgrs6i7E2C3sbKbCQZ/hJC5Cm3xxy7r//
	 3muN3lvYc80m99ngsUkb6CxHUAXMBtqLp3gZ8FY4r9h/mDdfMIa0W7UHPf3gtnDpElkOR
	 ZjJUCOcOrABnGQrI5RjCiT4K5dcnvMiGYjJnbHg22JTylhD3HaSEXowyqu1K2BdGg254z
	 RigRs2OmPBqP2CR6Yja2GVX+LFIy/bdJrUXiDADJ56Pc6merOHxdUNdNLDctRiRKl7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
	b=SSn4Q+tsmyOc676nk3hvslR+PKJ6S6t2zYxpsXleK2GBYXrYzKFiNj1pnRRTa9J90C1L
	 x8S4zx4ebdjVKJDRX6cihItlIgfC5U51WCWQXMAexcXmK+AZirXAtNd3jOGO3yW+h+bUO
	 PmIIGVjTmE2km+MSrGylIglZ29ryRz4uI+xW/aIjesVQDZWsL8RhnbnsUWk42HVlkMYrX
	 eVFoAw/+j3gYkYYyAk9u0LwYty7jIUbj4BFAy3V2mNeZctvjnaamNBtTBZfH95ZUkW87M
	 YiCGbzcrD95rtFIGMnI7O0yeiwrvj4CG1jBzFRCMbO53RMCeK8nvdv0372SQquMk8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmBbKZwl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvihhHxZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361DD606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NmBbKZwl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QvihhHxZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2co22052228
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=; b=NmBbKZwl5fa8oLt+
	bsp7oHbXWi/rhMC1D/iBG/788aaGhpgIWg4yalJgxwHrJ1C+LzgsuuAHjIKLt9hg
	YiKDbW4la4xe2on/UGL2UHZO9Jb+zDXNFv0SRGg9n7GzAwItjjiFzUbq1JRjKdWV
	CUhFCe9W9XjcklkE970pOXpY5nrGDJ4zr3YzdW2W5IDdSxL9BKv6YE36Hj1OPnyC
	T4p8JLFRYT5oAoPnqvj2fCrvDQqs3gz8XjTu9AUV8qfObU5RHdASwjlL0zIG7XVl
	SVINbZYl/pGBVRXHnoNnV8PXAgJrB+x7jdmcng4r7x4dRHhpuAqIZcDOAfnMStbW
	OXaDkw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu00k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:26 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so39426e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341666; x=1797946466; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
        b=QvihhHxZGEPcCxtieq2tDzXfkAf6pXAc9TYcYtNvYo/Xsx3NXq5/wrZfg0c4x51WcI
         u9lWDby8CfS3n9Cm4xaGSfJwsGV86jkAdgB/W8N/O9/5sEyMBQu0a94a5t2LTUBJFxJf
         goI3NViSSrvwwjx180UzTKFjHMRcU6QE6kFw8MpFLVIzPu5NWchfH49wFucrc9DVioJd
         RGTLwelvLTB7PWF6BopG4lS6n+cpKfAkgW8r7MLLRAQyGYNUpFm3kbWzsnG/qylfHoEq
         NaCIshyxYnNhS9kBBx2yUGBdJVd+vG/o4eob1WDFJZN8xTiMfy6mD3z3qmHJ3a2PCYRN
         m/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341666; x=1797946466;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTI/W+SUWWYXS6FxfItRiCRhj1W8fJjnVjNH5fHQ2NA=;
        b=d17SzanVzHcOUc5tc6knHlVKysAPhR/WvT9HvHq9h1RyFbRxEJC+pu/TYpOsdAlk+a
         SKal9TZ0xZlCkqCf88uo1HwurquW+uVdNZF7nglKtKXvr61hpeQLvsY6c0t5ZKbp/+KN
         X+jelJtRmdiEoVw0mdkgqY3MCXlhClRMNYiCIusHbVjvmoFBZFkwoVuoeuTgGKY9kFSp
         XpstKFLUeWTmADrHSTQbH16fVnhvG2jVoS9FEDBmQXIqX4guvPNS8tTwyZ/H2AnWNEpk
         xQKG/oZWRYtRBpsmPBbKWkMEJCkugGLelRUvhEh71/DPUTWQjL6/zD+S8VrUrwA/av5s
         g2+w==
X-Forwarded-Encrypted: i=1; AL+hErE0b3WV8eQBXQTMsMliFdwIQ8THunJXp9h+QXTkCTsgsz5SMcJPoa2F3D+QFPdVupwpouE+5wpGRL8JUKv8@vger.kernel.org
X-Gm-Message-State: AB4q+uFFctLCBtUIPoEFDi6SgbOyJ2a4yGwxjVqZHqZpg2emzMBjbNHD
	Rl2ARapxOWLsI6oG30Oo86SPphFI8lMg+++6yLx9ERABgw8p3HFxobRDbOacaKtzUW+ZNNapj2I
	rwejmy1itBXUwJE/xl9AJG2t3LkApOAmMv7Jiku0ffHibZU1JunCv4fUBftUjBhe7QfWyiZtMgx
	cL
X-Gm-Gg: AZFdTZcircngDDn5eBU/JhOe6082eylnSaQQtiml3qGsH/OkNhtSG3WXu3j7lmhCV19
	GXIebI4FtssXsvCgAzIBcOUSftgPK+qTfuT9h9cpTc4iZFway2ho70OZXgaoJUuMwdz0xWbMXTe
	3NFYzJs1OZzNIQbPf1GZF9FIIub21co+Jn7rCsZc2viYejzI3ZN0fRH2kWDSCiEcAeL560lu02g
	HZHMQ5yDpiKRvYIALg5PbqzZ440rcrqGWwAcKkImoJ73vCIc4zacXgKcTzgNkDP+70Oyz6xBTla
	kLYal6yw+dJeJcLiRNIVaQazfP2NzeK/49A15MFvv/apqY9OnUXhqnazc927ieiOgQFj0eHbWsc
	Z4FbMX1TrsMVj4r0ry5AX7wVOA4FnEG8xVE0J6C1nAi9SLMWWCwaMT1xIRTEso2mSnxCSRgE=
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6428309137.0.1797341666071;
        Tue, 15 Dec 2026 05:34:26 -0800 (PST)
X-Received: by 2002:a05:6102:6219:20b0:7db:f8e:69ee with SMTP id ada2fe7eead31-7db7c0ce964mr6428293137.0.1797341665495;
        Tue, 15 Dec 2026 05:34:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8d757b84csm4119521fa.1.2026.12.15.05.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:34:24 -0800 (PST)
Message-ID: <b8903f79-4867-4145-82b1-b916dd3b279b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:34:22 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: nord: add CDSP FastRPC extended context
 bank
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava <quic_chennak@quicinc.com>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7VAiNdtyL2a8
 kUaPI+fgnH8RTqeeNnqqkWFzjPp4s2fMfNhvlESQEzsQs3rVW70L2faWfP+C43B5ZbvjX4QA/N/
 ob0GrJeGvJxDlsxC9eook4kaQfIAGbhq8r+NCg/IZntCoDVuguL9DEeT4cx3csH2hHdAFFOrUaS
 VZTL29X/p/ls2ApPhZ8ezF761AvRT0jrI23bj2m3Tn6KaGMSQphWJTt7lQexuS+rZznSq59QySV
 4bERaolxHpScGoA6KnSwe7umEu0dPv9lwq830UuO10Ar+9YzFew7r5ZRmyLaG4nt2Ef5B1R45Sm
 zUpXVCviLKko1DCNH/gGigJww4Ae9eCI5UqqVQ/PR0ciRphn+4pkS0T7htIrA5GuGs8PaKI1U50
 BavuYWB3agM8c4taP3PV9jzmDNH3ElClEahBCNnKHgVg8K+X0IkDaea+puJ16URtNdY190r0n4r
 CNUo38d9v2fCf6M6ihw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2141e3 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bNHVkYV7ghwE4GTwlhMA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: Tgg1wy-OD7AhC4gPA5UzpWgcZyH4T0B2
X-Proofpoint-GUID: Tgg1wy-OD7AhC4gPA5UzpWgcZyH4T0B2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxkNz6xZ0McKo
 t0iZJB+VNwfkSBCPwjWLa6aFjj2O9u6RuZZXb2GUzlYauuzsxD6iB95dqxDlABoOL6DfjN1PZ35
 cJxS0EdKvPG04OnViKH/iAw6gALb4AY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On 12/15/26 1:57 PM, Anandu Krishnan E wrote:
> Wire up the last compute-cb on each of nord's four CDSP instances
> (compute-cb@13 on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
> extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
> restricting allocations on that bank to the extended 40-bit range
> (16GiB base, ~1TiB size).
> 
> Bump the fastrpc node's #address-cells/#size-cells to <2> on each CDSP
> instance to accommodate 64-bit iommu-ranges values, and update every
> compute-cb reg property accordingly.
> 
> This mirrors the extended context bank support added for kaanapali [1]
> and glymur [2].
> 
> Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-1-fa9e14900313@oss.qualcomm.com/ [1]
> Link: https://lore.kernel.org/all/20261007-extended-mapping-dts-v2-2-fa9e14900313@oss.qualcomm.com/ [2]

This isn't useful to put in the commit message (which is forever
enshrined in the git log)


> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
> Add extended IOVA context bank support for nord's CDSP cores,
> mirroring the kaanapali [1] and glymur [2] extended-mapping series.
> Each of nord's four CDSP instances gets its last compute-cb
> (compute-cb@13) designated as the extended context bank.

Please rebase atop

https://lore.kernel.org/linux-arm-msm/20261213075441.37369-11-shengchao.guo@oss.qualcomm.com/

Skip cover letters for single-patch series

I don't think the driver/bindings part for handling this ever
landed..

https://lore.kernel.org/all/2e26e864-1f17-48b1-b84d-17057e7a343f@oss.qualcomm.com/

Konrad
