Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851802;
	b=LtrqDVH3Y8aK2QZJxlT9EnsYzsaCimvuIQiaYXrDM4O5KYJ8MjksqMu+ojB1+gefS+u5
	 9oDlIrMmg/57NSJ59rxSPN4hlkNu0JBOWOJn7m9sVb8y+4k5E7uBCS6TMmfVHHApLS5WO
	 q+qlQjTJ6cEf7zfIbjhohDok/Gv0uPleeUoa3gU4eYRNClawxESFpST81j4A1AYF0FaSR
	 dE9lmOFtiV9M39xcp2B55WvJy8iTzMmixswNjJPjI+cjPLmQ+y+L99fgrlHaxawKdG6OG
	 iOiHVwlgt8ljGP/GrDZhhbd7ipsT2Wz+y2M+uFEgtZd/peIxd8GufddPuXcblckGr2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
	b=LpdzUw9uxxNgJrsamphBd2tZvd/UWvCYL68MvTtTDyz8JF7YVS5bUOX09kcRmwyjeTk8
	 YHG7DJEkMFwxD4/l2r7FKsekNz71YUyxA1U0ZRQo0znRS3DwZQ7V3uRTxSPfPMWdYOVvP
	 AS1LbjoxqoH3ZNnEFZlI6Xxv2uVY1jDKDPKwNgnTR6WBsi6TONBympaRy4t9wH4gSTgJm
	 J6PinM9kZV+uHG0rCp/9g8LiNmUWaZaFFEi9sJz2Or8hmR6GIVhylK1273VdxeORXCa+X
	 mQVnHl4Zk1OD7l4CreS1tKgSlaTc4LekKX51eYMEiF/1Kw8UxxrIq5dHZAy2ckB9C8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA99606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nhvR1058964
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=; b=LlyrAkjP7Rk/SFkH
	5l6OnJ8fbv7Zv2I7VEqADFWXpnAlhfXa0iVPvEMBmShIzQV2dPYiuFyBNSsdUPje
	ZO0UII82Vku7NVrhbsSrPxo74C0RD6PDAlQbMb65a2+MLkbKFYzTeONpZeLrL1Cw
	+fFHcHDA0igwTcSAXlFh3YlT77IWnR/U0g6jfvAvmP7qoZQXxegIm8aPOGwt2t9K
	G2L6lG80tObFU4ytbAnSunmK8lTI8sUJA7eIvAx+MPj81ZISyE1D0KUx/5/Q/gkV
	4wLVow/NQPpWuUCCvP4L++2yroQJi74Kge9NLbRibI6AVQaW/yM7igOQxdf0Wr2k
	JXRHLQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx8hes-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9247b0594e6so1338386d6.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851800; x=1798456600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=TrJ99YTIq4qQmN3vY7xrxLZ8Ytn1yfnTdyz5AEMxHqsCNy3z4ZCyTCrx5RVjrW7J3g
         YVgRWw9k9hiVT71RXinwy+sLPPWMz1iPoO00DDIfuXRu7Ud+KDa6F8gop2luyHUfRp+A
         4MiDVAZHuYlbiVn77xe8+5HJv4t2yGoo8Zm9sMH4cD3euDF664nl+kCnu36UO5mwLGlW
         +SVkoWM2bxBpncbX5WsZ9c/Ten9fega5KJsdLcBd7Hd2AwjAuvbc1x+fx4iF/SZJuTMV
         LsuMIcPW9uB18FzGS1Pbtw4vgE1RKSHdewlIvoXbFHqRtcNo/F9mRkysXfI12yj1DoAy
         ez1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851800; x=1798456600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=crSsMooW4q7xxdPDi5/RtLOc0DPgiiblbBgbkFRz2O/hHtfoz3QZR9qSGV5bhqKX1E
         MhOIDR+zuS0O5fBzXE2Q9YhuWLx+1HtJ12DIpldVvdimvT+v8vWnxVtvUb6a9QP6nWRk
         pZ8WoX6nt0/dJAriWnejMi4ZLDWSptvDUk9F+bWOyQCMgJYCSegoxsFhEw2VGhVTq5Jw
         ZOgmmXMemYdWogsK9DKFg1+U1LfVD9NBnDA2dBVdEoHNPRLqastF4K9AFB3oK4sMOPHf
         GyrCByYAom2y6l1c+i4VGWIN64H9IPcEmw7IbdstOOjKGcKc/o2H7l7Z5AJAo7Zoqjn8
         V1ug==
X-Forwarded-Encrypted: i=1; AL+hErFmkNMrrLpvutZuta6rlk79fOqwKCcrOtArh72ELlBSSdSj9aGuwLsWudZgqqInB8P424BE5XqTRCRf9Mu1@vger.kernel.org
X-Gm-Message-State: AB4q+uHhtFiZwcRD1QrjaTrN8PePiPSUuO4q2t+VNtka2A5hOQB4NlOT
	T83/Ao6KMtGQCZAH9FJFWxEuZkQSg2v02ELtE+bReZJ/1v0Q9TpJg79CoWwLJWMSKsJHDbQMbQb
	P8RZviH4YMKP3RHHy7Vm0SsuCa2eagdA+LfhyMUGaP6XNwJx+dxr4ggUDqVK4KK34vklE
X-Gm-Gg: AZFdTZfRng2Z8KNhE1g8NDFLXF2KGMHJO+N0AG+dQdgWfPqoknDfrrnTwKN1Umk6Oi9
	dkZrnuiYhDGImQ63K1ao4203aMFGdx+Upx6xtUnbI+CcB2UcpjhxlXFTlvl6zbGnb1ctpIg/VuZ
	0ZgPHWG1cNBrEmvBIzDwCT5oXuFKfAmd6uO6ef6Z9whiYrqITSbkOMz0OfK3Uj6xBSta7lE1cXo
	iS5hPIb8GIam3I709JXlQK5UrL15qVg/OoQi3EjB+mk2WPx8pSTW///5Ra1h8tVSrB8pIdJ9+73
	wPaFqjH8c+kVh3njK6NiPj+cLLDNGSynl3Pq1j0TPW9O+jkDBdiou3n6wiFJwpfH+Kwji5fPFsv
	h+TQKKQN1VcmgoKn1+F22OYFDhJQ3gXRwLmjb9POeX8Aul37Bw0qh6PLvtS41/gfh3ryY7vow0B
	8ntDbwaA==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697821cf.2.1797851800153;
        Mon, 21 Dec 2026 03:16:40 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697511cf.2.1797851799570;
        Mon, 21 Dec 2026 03:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm163416766b.16.2026.12.21.03.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:16:38 -0800 (PST)
Message-ID: <01b59b62-1dbd-4a51-9b7e-0e3e4f13204a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:16:36 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: enable iris
 video codec
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, abelvesa@kernel.org
References: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX1bcB5qiKNseY
 IT0eZoV2Fw/qCwOHKz44yGH72wjzNPzV4q01D8Uv2vwZWHWJxkBVcp4ygxJGX3d/k6eOJTtzpkm
 tATxqyOTwO+dHmLAroWblCNiC7ctvTk=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b290a99 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=uy-M0YMv_KEeMM3HkTEA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: 9cSkQUuVX4jhzzDERhFF1G3lftfMj4sQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX2Y7lzV6yM1EI
 ghyNiokX2AWUEnhmOoR2Kz8al5XXc7vMYPsgp/YMTSGc5zJtesgiqkbw1X9DsDvju/wn3IA5KEy
 NKvPg/V8eZrYneW1yMxJXL/K8+kOLbsQEqL7C1D7tqJKU6i3tlaDL9UJ0SxOW7pH0f/ggine4bK
 Uxxa65gMw0lLGkv1yHKQUWhzqrI7qOGqyTEPRAT3fjZQXDw7bD31kfH4A0h5SGhSnXGoYuj9HOA
 oH9XBpFIOCne3yMsvmooSDhiDd5pO2OspFyStjOtH5/ewXTxmXVKp8LXCUH2+56gDgHIIXciATE
 qGbs9aTj7YRWNWXkb0pzmd+Mm4b/9cFy7vlnvt3RpHRZwy4H2DhemJmv6AEXB+UgvVI35L2fJEl
 +turmrFSx500d4dE+MzXyQniBwG6xmMT0TAj3onsQiaH4by0Q9l6HKJYw92IpH0jDNwRWxhtTlx
 XUFFzaN5/+FmHALNEWg==
X-Proofpoint-ORIG-GUID: 9cSkQUuVX4jhzzDERhFF1G3lftfMj4sQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 9:13 AM, Qianhui Xu wrote:
> The iris codec is wired on this board and the signed firmware
> (vpu35_p4.mbn) is available from the stock firmware, so enable the node
> like sm8750-mtp.dts does.  No firmware-name override is needed as the
> driver default name matches.

This very much needs an override, so that you can have the same
rootfs shared across many devices. See other board DTs.

> The GMU keeps the sm8750.dtsi form (gmu@3d6c000, reg 0x03d6c000/0x32000)
> with no board override: the a6xx gmu driver derives its mmio offset from
> the GPU base, so both the vendor 0x3d37000/0x68000 and the upstream
> mappings are functional, and the upstream one is kept.

How is this relevant?

Konrad
