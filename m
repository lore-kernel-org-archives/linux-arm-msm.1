Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853849;
	b=p1vGgNiG3N3dPG6GEOetaMqEfMje40E+FdsyamarT5cMMg0qjk1SuANuuAqpu/3Ud0Mq
	 WMZLoHJDR45SAcQLdecWJtbKfjk+EYbHtTQgV4XE6C16KQSjeQntqD5L1wgIQqv1lqa6a
	 LF8G0iD6YwS11IC6IGtSLKOEzseS7+FZDqgdMUaQv8C+8d1rrQC1Zevirec2+/IRI0nLS
	 Z13Bqv+uMqNLDhSqveeF4h6nhxKLQAjQvUsxNfrH+ILcW6lPbFbzqXQGIeOBuLxVLZzTq
	 +Twv5yfFSAXk63tdl+E7DgCzp0G1Nuul/XX4YVgMjO6McJEdZSpVDd1FXyfZ7feoJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
	b=ANdybzkH1TGV1SgjXQ3A1f/Mmd9vCQFdeaFkqukBTJA8IPPfsl5oA8FXRqM10G4fOJC9
	 vxTG1AXs8ee1bpyq8WjoEAT5cyNGaEVcbkkiCMwDatzhigNXGziCugRMtjY1xSpXEAqSk
	 uCUbidCtaHV7NYh+XvcLp0n88m/OZJfytdb5C3yWhodmbhxwkh2FVy2tJcG5WHJxxaoKG
	 JL2kaoN/2BL/8qxY6/+TZes6b2wZ/5FGQLIuWmteBArpP/emhnYuoV8juVjntaxDrePm+
	 ZV0qJVQxxE/b1yDYmwuy5L2u+keitvI80oeETyHbeIOK2AeaCckPxrUnDyzWQ8OoFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmrWR3ad;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyFkjVRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B31606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmrWR3ad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hyFkjVRn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV58T3464416
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=; b=lmrWR3adB2JCL2g9
	zBanT5ieOpHd3kI8Rff3PaHJL5NSRFTg4iQw9p8LKFpYgIxk+/d3q2PWkWIYLo3y
	5Zg2eOl9Ha3vcYOgeB2NJ2UXJTQiJC5NJOeztThlwtGvfSkjxK+hBuKSK/Fo2i2a
	mQAWJEKmH+omi9DFeCh9o6HPwS7sDBI2pG8vCptGJ6sSzsb/UalsnPOipq4/1l8g
	pTGZmVzPcUGISKVmmY/SfTZECSLUtRTlbQpO/97DjDXLYAKdGSlZYcZ7WPSD3xoS
	nr2NGslPQtba+9BwmM6gZSyQc5ewHAuEUfHkE6zS74kFDmxvISvEdEBk54DfcXVj
	AVOdxQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyg489-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:50:46 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9249bf875e0so14236d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797853846; x=1798458646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
        b=hyFkjVRnWdJ6cKyeagg7DK9AH577CoNOQjcLHsE/RsykAtFjoytr4z1ZCEE5AjdZoV
         lc3SUbCdBQQsOIYdglhhpXX7ulNH/ryP6tS7/Yqpp3xgIE9l9g5ZWwoTqpKq9HpqPfXs
         CipBkilIxhkSYazGzee7/dEYcV5Mloe9jGkutuQW16rj/TJ4H/4MAUo8v7Gt75QaU9Tp
         FSboqG3jmTkwaAQGL8JgRQrl/0Az/fKOv0OjdkLlh4GU8U0Z1mTh9rOQcRmAEmyv/+On
         MNBZ8FnGbYKnjfnWFUgZYawYZhQtDcSRrP/Spui4yfI8YSTGsQMLOyhwGW6o3P20EbTr
         OQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853846; x=1798458646;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CxIH+t2tjC4CicLplRP9Sw6HlnFeecDEMyAmwNmJHo=;
        b=1QtEgUKwFlPaPpF/hTxvdxEILV6/WAcJW++a/kdhd6j6TvFaRwG8ubHsJdCAA++m5i
         BoUPe055SZMVxQsnRjXOFNH40wK9v9GUFAFZ/lcjG82r2hk6aFYVvZcUHJmapJkPhCGo
         w4unHKFY9c6q3M1WKjQx/OCdXuVLMiTkjTH442NqCjrQrqDHORYFNNxBgofVDV+OZ0Dk
         B2H04N0B0T6JVwxFYitYj+o4WQnO1ZCJ1hNfWtDUd2CzFVN8Gu7SSKzXuVynBKYIl+/C
         erQH6L9/1PyGUlsgdieR+d/fDA1XvV75Qu31HFX4xnE1BT9kiaJsIFsJ84mfhPA/hf0y
         MLKQ==
X-Forwarded-Encrypted: i=1; AL+hErF4VeCjUsY4PZWlXLii/EqIdK/hS2zA4GF4NFxrtGyEj0hbZVSQkqKtgKdQXJBYVYHyBOt4KXX1UI4zDcVf@vger.kernel.org
X-Gm-Message-State: AB4q+uGbLyBrQaNtOKeG8i4xJdwY0YBSkIMinh8oAXaaAo8Nw+04Ejsu
	/gYVIVlkwpRYC7lzaLhcm3i3IN948YeOPDLjUU7FzfH0bU0odRIrI6saDMPrNw8uwnz7k9wP8R7
	O8MdRqNksvpy6rSIN6yfv1rqHDzUTDBcgWYjXoV2sL9zRHCajHbUQ0sb30xS1pIhSshNAq+JR1d
	dT
X-Gm-Gg: AZFdTZcqPBhbm62xY8hS3fVZFmBPDPcXC8/Ja5vp/skkca3YbbsM3Mbq2KWvOQTsipP
	NWoltt51HvUVcJ+54bY04cAFM5EcoEdizMW5JCTwx4ihH+PQrBkYpLR/sD4Pzu20ynwcSjAMYHi
	Vo9IA8bDsvF+ViDUGBKr0mnDFilLUwLiNcLp3ktdYeV6uiodf8GYBwG2Bzdqv4UkRFtsGXh0Mno
	6bWFc7FUp+YW/apzkTTo/Bi5dYk7KfSV1Ew7zlEVuslZ7XGy1pIMt66qrUY+3NYtqJved7A1/2A
	5bplrpM7SJz0rYfdKkOpkh7GUCtQhnh7FIq2IsIFkfUJhOJ+m/Ddb13gH0ZEaQMFyxYYMsCzbd6
	4VDGL4aLUseqehLuu2jvL267ykVjQFDhoxn5BGkfxiCPtGfGDCxx+KsYFR+tMsRg5Ikrp2QU3Tl
	0RyLMNOw==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr57304721cf.5.1797853845858;
        Mon, 21 Dec 2026 03:50:45 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr57304471cf.5.1797853845431;
        Mon, 21 Dec 2026 03:50:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm164675766b.83.2026.12.21.03.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:50:44 -0800 (PST)
Message-ID: <fae6c7a3-c438-45a5-a941-e7bdf3155be9@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:50:42 +0100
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
Subject: Re: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume
 failure
To: Nicola Nicodemo <nicola084@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261221111526.12324-1-nicola084@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221111526.12324-1-nicola084@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/PZvhDeySTf7
 FJKZw6AazoNGaomDZaB3ajwHlw3Q6R7NrdeH+IOmJjvfVyYoS4uS053478N5YAZwGGIRo5lCoa+
 4Ln2FJ/TLichTDtD4QqzN6bbOBctVLY=
X-Proofpoint-GUID: 8Rb8gRche_NhIxegass3ARdfsXrzpZ_9
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b291296 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=KWrv1P_FxH310fcWyUIA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX/mFhCp0GZ/VU
 PIwwVDbI3Jo33uVZu/y9eSGomiFqEiBdB51JJxC54USCJUhphxzuLzMnimq/GW/r4nN5WmmIB9P
 EYi39sU7OwmzRZCe8D8MXDBpbPWWAxw31OnqPZHRDDer4Ym6ALC5KfabZGRMu4h6pS43vxVR0m6
 vGBT/hLJUChXe7Vuqu87gLMXf/pnl/xeme/yaSUDfZwDMYVlqNeYgo+cEWatfvUFv88ISc9BoBD
 5c/PMKL0/IQBU7K8yWNvjecEHr5oPoRlHET9kEfEb5T9HQo128HidrfmjEzN5L/bkBAPTCNGoCg
 gDXRyjQRr+eo666Qy3+Epho9zMiupeH9+n1UTrkKxon9f19S7eLew8unTQaWG+cXXfZsljGJ3k1
 Tjeq24RkuYn1mHdo7I25yCveqTWgiIaxoZo+wNtlrXkqL14VoAzlcl0MJ2FwcysLNOVXhi+3P8u
 32uwzvpJbGsX/hwq+sQ==
X-Proofpoint-ORIG-GUID: 8Rb8gRche_NhIxegass3ARdfsXrzpZ_9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 12:15 PM, Nicola Nicodemo wrote:
> a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
> interconnect vote via dev_pm_opp_set_opp() before booting the GMU
> firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
> fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
> directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
> vote pinned.
> 
> Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
> disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().
> 
> Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
