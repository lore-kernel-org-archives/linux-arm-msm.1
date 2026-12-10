Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901132;
	b=UMMWXolJDIb9CbqyF+8rDFC2x6Wktch6WZdQjTBIY9ZUHUJ7NdkqWOK57eRRCno9UORJ
	 ZY0iMc0/XnMjQi1nz86t4vAtWj4lN4pKQOKMSr2Q3FTpVdFa9T5DGTF3mruoO0RbCaX8h
	 uPwE0JhkLaeOsHUhYheqyVd4kcmdNYQYiLckHGTcmbcVGempN6HJDmHa6/jpzUcXfweDp
	 lIje092u9wYI2WzM+VaHaZKksLwWVjM2pYETxbtlKYpx2C2dBQvTRbDOu7/G1N3LWgz+g
	 wSs8p0Z/poF0DdOkL5RqXaE75NKI7g8Ogu5nqxYOx4hPmGI2OHtvR2HpA+/JUionBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
	b=f4f/vn94AU9tfOT7u28bUMStqlZA5Amrn8CcwyBNFEksm9MUMM7gXAotvfh/d+xnj779
	 g2RxrJB/e3kDBji8x2Dl1yR7P7fbll3vZo8XP7QCJRxnKZT326BSUPEBzBm+/OmsaxxD0
	 LXyj3kgkof54d5i+Xy3EBkV3VtqBwR1FDceIcimUTZ2pccHqYVQvJzhExuV2JobV6ux5H
	 J31V1F/i26iiIB1gD0DUjT4oBFbirb1d3l2CeajA8gybr2xf2UlqsIahE2wofNK0tuePW
	 67LlEGBT1V31teLom7Rkmu6cqSFX2d1yKsPDKpfQcp82q/aDXnHlpPXRUxrkfm+S9dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H47gcl1R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNYeXpRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6E6606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H47gcl1R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HNYeXpRn
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8iSRp008384
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:12:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=; b=H47gcl1RHZAWxXOV
	RIvJS/WI/n8vjw4nxjQj5/cbmLYVPGqeOWG5T3P8QOe0/IU5gici9HUK5NPlH9Ts
	dxZghCaY40fjg04wx5QzJlugNH4r6aBUoDhQX6rnmoBRAYzR4eTKbtM1DddLj1ZI
	Xr368LZl087tg3dKiNEdX2KVuhXXty5Dx8Via6vsLiowqx6GTyGf6tn883l/9WgP
	jR5cV/LPeMMsXum7ZPS7I4FIV2wfuuTPp58oGs8G9tCEMLegimdMxFww6G/tZzt+
	N4rMc48fi0BziKufgtaEEb2g50H4SIXNrWV0QJymAQKSkypefZBW9Z9y6YYT/P4k
	AaEe6w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg0398m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:12:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5476f5bd009so5415781cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901130; x=1797505930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
        b=HNYeXpRnA0iBR3IHtTHm+FRH3nZhpThLAAVrvxUDLzFoGofiOyfsDS/jr49S1+HAnZ
         7hCRoAYF8nycmw2+vFKeQL1E3J339oSyU8S3wsp5vzl4k4ao+5uth5NoovMNNJv3GOME
         AhgUOCwCGeCBwn7MhK6WzoYfZYzltpW13BKOc8ET8pkW69+WG5L3DFywXuwQkztrvgoB
         CW39gUfk5VpS7LSQIgHA+YDwImg8opObszX3x4raVv2X2ccI//vjNa9qlP35Ab7n9rvl
         75MeH4IXdNcI1+tzn794dMpkxtw2JbYIn7CV2Oz+vGfFB+UTRlUl/mdZYSkCxj/sVQJW
         VOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901130; x=1797505930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4aHuoVaNw77/qfz2cEES0b6ATrPzPm0qNuFLP1M85M=;
        b=i5VbVJJMl9viQiNcfyvxJUpUdbYnf5Vl2O+T788B+O0O+eETZHXpkG+3zG5liocq1k
         6bZ5Jz/tWYwnq16tlCoJk1I+Nt8EyKMZpRkwzA7I3Q5f3lCBZlz2m0t8yDGSuzs8YM6Q
         JqfhzLwNS8q3eVK5vCDnrhxaBsQONmV5/m0pmB8mC65hSa0v+FyUnRDBwW2LBIFRLdfy
         I+GSCJKSdW1RkLOyLl2nxrkdGfHUCH8t/aNQt60EJ8bMotqfpQjXVnhR2UIZAjxbjtrw
         XHylJQ4dCIu94qdFHsSCiqCF6rekHCYAQfUKMDWGXjfCwOC+KOtnW3qdvhHyYsappWUl
         SKOw==
X-Gm-Message-State: APuU4Z+P1F+kLmxYwY46shGDkGeyDWGloiSdo/8iOtq/4TnZRs7m9Uo5
	A8fTL4Hx+MyMAl5C9RA8EoRWsrN6kc8XERGm84m7xUOJs6lZtLauD+lR5xsEQsBSxOnCts4NrvZ
	PQKULwCw+5I7UZN2a96Zmf/7iOpHeqP1YOEh5bdQ2sfeKAa8xFXQwQ6350j/J+fZ2Sr/1
X-Gm-Gg: AZFdTZfyi/coRvFAcTsavWh8i8wMOXcIDbecWiIkBnjmy0tOfiBQfyRm3Tri7efeQnC
	mZmqGirxrnVij0uQDJOlnaFlzoYBlhkb8WtOC0qqOeUdLGrfcOnuNdWEBseWsY91xwZMBg2i7Fk
	j0/75bZAA0O5TdHAyjHYxTQJTpLHzJL7UeJE2gkE6omZYy/pbjG8pxQr8fZIoYsMvC0hI7DXiJ5
	qnIlF/QMas6FMFbkgDJpRG2l/JEegORkhmkDg0vWUhUZZx94D5Q7V+Okm5cacDiyBwzvFKZxLAF
	coxLhTDInWpCiXBCqyrnG7ycbNc5aCldskFoFIDqMr4sYxwHOtXThr72lTVu8j/GfTjGPf69Yqt
	aj020SgFb3p/NvRS9PGOjP2e8wWUw+xoQ1Jr9n1Lm3igJiatlcWAEgUebvBbgYs4WYl5pp4c=
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr106628871cf.3.1796901130226;
        Thu, 10 Dec 2026 03:12:10 -0800 (PST)
X-Received: by 2002:ac8:5d8b:0:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e7da49c41mr106628391cf.3.1796901129698;
        Thu, 10 Dec 2026 03:12:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c47a2bsm178882266b.56.2026.12.10.03.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:12:08 -0800 (PST)
Message-ID: <715f97f4-a05f-4dff-b21a-8b72baeeccef@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:12:06 +0100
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
Subject: Re: [PATCH] rpmsg: glink: Hold back requested intents until the
 endpoint can receive
To: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        chris.lew@oss.qualcomm.com, stable@vger.kernel.org,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
References: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: K-PfhxgflpnGpiLUxx6Who-nYEsj2eTB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXxKnPfcMkVCQp
 1ZxuaNaHRBD9WjiWaVmwGPWiDiPNO+1DZq5CEosMvljJ2Xr+sGY99743cbWtnhgEZDRFvX196qu
 Ldqr6Jx7LcCYb+DKDQnHNpVYwIJPwThgV60K2k/TqZgv/CQDs+Z7TIxywYq7Z1ojfqzRzEvtLl/
 eMuh+MpyIWuEhkpdQF31YlXp+xQLIOgiYtmu/IOap3wz/NONaFQU/AdJMfocRBORZjLgyNHtO6X
 NwCZQoF2gaXfX63UwP7pDP/xwaqRCVTQIFHbTDiwpeBlys3fuWkD2aUDFXflg/SPhJGDmPtx4Gq
 007ped6iwJVYXQq7Pp8hYRhXUCjvswZ0OrD73mjmTd5EPxHAIfcBSU/7it8e760xCozdkhLkmsB
 Psveb7+a5jb5WJ1BTvNk6mnuDnYE+ysAvEdVgDIOJ1WImbjnCYmGthUSo5FiuOBQKDj5uSuOyJ5
 UHjtqDs/hn2+MCxKLZw==
X-Proofpoint-ORIG-GUID: K-PfhxgflpnGpiLUxx6Who-nYEsj2eTB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXxRMCXNPuLbiZ
 9l705xVvOrzZEClazWj9dQlY25OjO3huhQXgcyXDDSzc/5N133huBfbfP9pBiYEv3+xjODq7kB4
 /KYA6NtspZCJWRd8mbeP0g+jPJ8aaMk=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a890a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PZLW29WKujEDMAFm7QYA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044

On 12/9/26 7:32 AM, Vishnu Santhosh wrote:
> On X1E80100 the USB Type-C ports are sometimes missing after a warm
> reboot. GLINK drops the QRTR HELLO packet from the ADSP before the
> IPCRTR receive callback is set, so the QRTR handshake never completes
> and no ADSP services are registered. Without them, pmic_glink never
> learns that the ADSP charger firmware (msm/adsp/charger_pd) is up, and
> never initializes the Type-C ports.
> 
> When the remote opens a channel first, qcom_glink_create_ept() sets the
> receive callback only after the channel is fully open. Before that, the
> remote can ask for an intent (a receive buffer), get one at once, and
> send data. qcom_glink_rx_data() then drops the data but still tells the
> remote it was received, so it is never resent.
> 
> Trace of a failing boot. The packet is marked received 36 us after it
> arrives, and qcom_smd_qrtr_probe() runs 0.3 ms later:
> 
>   15.141864: qcom_glink_cmd_tx_data: rx remote: lpass
>       channel: IPCRTR[4/2] iid: 1 chunk_size: 52 left_size: 0 cont: 0
>   15.141900: qcom_glink_cmd_rx_done: tx remote: lpass
>       channel: IPCRTR[4/2] iid: 1 reuse: 0
> 
> To fix this, keep granting intent requests, but send the intents to
> the remote only once the endpoint can receive. For the endpoint that
> the rpmsg core creates for a driver, that is after the driver's probe()
> returns. For any other endpoint, it is as soon as its callback is set.
> Hold the intents back again when the endpoint is destroyed.
> 
> Add a mutex, ready_lock, so that a new intent request cannot race with
> sending the held intents.
> 
> Fixes: 27b9c5b66b23 ("rpmsg: glink: Request for intents when unavailable")
> Cc: stable@vger.kernel.org
> Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
> Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
> ---

Please take a look at Sashiko comments

https://sashiko.dev/#/patchset/20261209-rpmsg-glink-hold-back-intents-v1-1-f0afa8ef3ebb@oss.qualcomm.com

Konrad
