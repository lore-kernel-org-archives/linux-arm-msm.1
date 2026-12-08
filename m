Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728341;
	b=yHhBMM97OxPXt5NBJBBAbPyjq3nWNYL61v/7P/aUAb39Pf9oZnRrXKNrQ+c1N6a4tMmG
	 pp5k06ud67jl4ncxJSupm7vLMHxJSJ0N+Az0vXPCETu1E9EFs64LRZ6GXD/S+z6BAPWyF
	 Lb0HgomSR+sY71EXS5XdBkn3aaGRqhWvlQDd7CMI39W/+i6i4j1xlYxc7bSp8tk0n9pRv
	 ZD9sQ36dYuAYX0v7I65XBxFWT/C1VUztXt1Cl8kVORjBucy7VMp6gRvfMH6cSQX/C+Zci
	 eiugaEMdci9iN/oXOcd1x6pD2WlpV4hwAUBF57CPOcz7zg5vg1c7vmrpZnRDhro8zlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
	b=A2HQXQmSBZjYj1n+H3O30c80Ur5Ba5VWn35R45gCZ7wF5vINdrN1eB37wBiAQnsoDje7
	 fjVdyrhNZtI1l3+4BohUB1cd0cZ052VzdFIbU4ODnB7SDglQZg4Ri0d44ieeqQOSEwPZL
	 qWbrm0L+4Ob+LxxN24OmyWtViP1X1lL8d9S9L+TJgbBjxBDYv7vBvgKdESv5fo3Mr7RmY
	 a6Be2N1xDDS5UXixygEEftlDlTTk7Qzeoiq2HfpwuqCU14nlZ2GLu7Tn3djHg0fGptiS+
	 nPX1Y6sLH9Qi9AdO4XJC5XKUE1qXW60KzF0WXYBdPLIA02BonUKEqSXUlEzC00sbBIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFiWeYMd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlINkRyW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7650D606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7650D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFiWeYMd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PlINkRyW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Aq8d31775892
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:12:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=; b=mFiWeYMdocoykRlo
	VU3Y5jfmkE7IQLOBf7T2QBtvV7hDjtNiCntX2KRzAkmMJ5Z5UX5Xg5bSNXjnak44
	NnhG5tau9l6h3t91Y9XzevM4JatXzmqxodjKHD233/TH3YZOgWkUdi47aavo0suf
	Jz+jx+eHJ22yWuqpXYQcQG4a4E7WsdqB1Vrc02degtpPqgcOGOLBLHzATg0veDFu
	2QInI96QeqyDnFNkxAKvc/d2+FEku4gMqvBs8a4IIA0clU1E5YLQmOAPZmAyKG/1
	DUWD7s3TGTFTUadEWfAQN8/rTpKjqG/8Me0Fq5L3ca8UqEdW+maBEYldk9qWJKPT
	hho7Qg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmathw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:12:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2005ce21so769816785a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:12:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728339; cv=none;
        d=google.com; s=arc-20260327;
        b=U1G6gy3TcT2JX/ZJlbZK75ri0MqPMD5+nQsKZKjJbhXI/vdZfSrEbZVZ5Rc7pj9C66
         ilmvyINeqccxRGAxqkDp+fuEbDusK2urzJZWuArpWK2EO1ewPD377Uv9vduqfDLNgqaL
         JZrVHLgclDkER/tadD9gF/bg4mkVPf++av+yusUCaVoOkBaMkSxoH39cHrRtlAsEljCO
         O/d2MqYEpvYVl+Jcn7pr+a1mVUQIc8t4xRI5t9UQqAF8tYnIm0eX7XTFpN4RqQOWNF1W
         ekI6snd5ZFLRzZbiky3VDsmQDW71jw+YPelLjSzCeaTJJDnbhCoyxTcCsfE9Q4kDfhib
         82hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        fh=h3OtlTqiAajpL4JAhepRAf8Ew/cBAGROeS5GuQZMaGQ=;
        b=ksdaKj36OiLIgCLTe9NNDZaL66INWOTVPsiPiW/7cADCGm7lEMcTj2XGBjfFFylgiY
         d5vUan12MeYl+ID9yfWZ/8pR/mGwzXYRsXOAu7y5eKfbpwHD2JHdRFC9Mi7xCZbwDF9M
         5KdUtE5Q++QKxSDRCEqi9v0wVS5bPCD78/HXH/9l+JVjwYH9cQBqWGj8lVOM6oSYbKbW
         BN0uTaYZ+haiSD6/VQiNg3QuqkRsymjyUjW9O/VL+D2FvELtqDyfV1u07NV9+LhXttKz
         u3nYDbZ9fNm7b9Be9J6TEkpwcPnyURJiyxNTW9UZzFG2y3u6oj3rdGVm5S9dZXtzIiAz
         Qm6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728339; x=1797333139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        b=PlINkRyWXifUbkZxJ4jvnS/VzMuC+XJn2R3EYbaKFsMB56m73PD0hyngMoOw2N2k/0
         AZ6T9JLNtFN5/ZPac0CpBI/ZtkpzjXJczGWzc/ruRbniq2hW5tqTbrm/+tykBzaVlr8H
         TaqFRDb2yULlNygbpawAfJF/JGZb+EZedApvhMWxj1oPC32IS4TDJOcUbEii5wi5LxFc
         AkSYo0hdPIwSLlEuiEAOEG2SDW33faC3ywdJgIZl8n3XKiB9V2e4lgScjqbopCoqZhob
         lq7Eeh7QvepD4pH5aqnRKq5SuOXcarrKwB8qe4VGHlHxEaI9Fg7NOS4AYDwMaz3ZXl4v
         gs6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728339; x=1797333139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        b=F4iYTedBF8W6KvUCwFsT0DJ/hMaS5Soh64XufrbzDmDjSX1Qe5+QNxi5ie216QKe8H
         +HA8kOEL1g2rG2yiYi4NGNhkrTfTqkpTs6mr8DXp5HTvTTVMJANKqY44bAjl6/eESfpV
         p0yMKvq5Hgpez9v35uXsi7GzaIBDGMDkHidP1fjDQBvQe6dce0W7JWXoJkCmPRLrZbPW
         lRdr0zIMdzgLHLq4NGWxgVJcf3c3/GLgZhoDkys8jkzI4TMHJcZ4jxVBCxHNR+Yctpqi
         XoE1uCADSABryI68mGCqGQHfy6g2+sv5n6YXsA0xH8lc8vJyhpCEodiRVvT5WE5niNMx
         5jGQ==
X-Forwarded-Encrypted: i=1; AL+hErEtBzQwQJgCcr0aY+BqJSoYfgMsiVfqFqfCrsLE/p86KkaIWouchrgkoo4US5qtJVoVI0UAp8dMqfClHRoN@vger.kernel.org
X-Gm-Message-State: APuU4Z8e5LUpUHKLsl5jtL2hJAzm1fktQPTRQiqEY9e1McC5RsWssvT3
	ZLYGKR7jNKziL2kFf293eI9+Ll4sIjDWqIio471Cr30VX3rdc9Dz/R1ycYzMkxuN47rzesqhRCT
	EGuZ5SrixK+skZxbyhxjOy9E+AWvxLVItAzh/FT6pu9Zplkbz+dGOzoBXUCTokW/zrDj0FnvEB5
	XMj4LcolPeM/wHPDlKRqvBzApn8RN0bYUQbTPKR+HXlQho60JFCJKKAwrx
X-Gm-Gg: AZFdTZfuZZ8pnlGMr4ynYpwHkzb5PK8wK/CGomlxvWQ91bi28lHeLQs8cR7zLoyJ1bb
	pBPZVWj83W3xKNNhKe5vC8uke9SAiB68vC1u4z7cFAsNkl/r11+y+Bthy/bvx++T9mvirp55cm2
	y1BeyLMA/o7DQGc3GJwU6FPoq3dJacxYKXEp+UCJvdJZ5MJyv3XbHv6ObbXqiSxCAHa95/DsOGz
	44AZX2x0vyZkAK1+beQy5U96ceMreMmSoqj8Afq+JZKGd7hNWctxCObAU6HKWWafI9ujxQAIFE=
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr1842561985a.12.1796728339325;
        Tue, 08 Dec 2026 03:12:19 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id
 af79cd13be357-94a82693d71mr1842559185a.12.1796728338825; Tue, 08 Dec 2026
 03:12:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com> <234eba73-cfa2-43b6-8003-126794170f2d@oss.qualcomm.com>
In-Reply-To: <234eba73-cfa2-43b6-8003-126794170f2d@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:12:06 +0100
X-Gm-Features: Aa3M54ocLlmpTOB-4J6m0M5NAlGUUewknNJtkQOwHrqxaTch1viySo2J4emDmrw
Message-ID: <CAFEp6-3HWBh4o4Pcn8EHXdS88kNCiRLOC5SZAwPX5Rgk2AWv=A@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] media: qcom: camss: Report the hardware SOF timestamp
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e614 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=C2uIrh0krT2CDQK86dkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX63PgFGBNx6EU
 jdZkxH2gncfnGAbUPNMD1+P35eXiZ7y6bNiQlfaUSebGQzgtLgti5Ex1sSAtbaPqGJnxh0w7WON
 8V+zJzAWr0krkivZ4NAY8mWWpDlPnJU=
X-Proofpoint-GUID: hnroUwVZ_QAsmVbuOWc9cwwJXBZsRs-e
X-Proofpoint-ORIG-GUID: hnroUwVZ_QAsmVbuOWc9cwwJXBZsRs-e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8uYdOsNrBtCk
 j/A7j4vq2FiipgPx1jHtEfcibYey45Cg1IY0mdmGYsvvKIUQ+TD33C4lmNxJC1c8s4NJkCFCQR1
 CTsWbETtLX9Asp+Dmw06xmlfY5orfxgSZKRKE2A0XktCocDPGs5EAQQSDgNMGU8otK6flw1YtmH
 j/WDmBtz++bgyvYVOh3jh5WjyxD99Q5aENuOEEQd/A/La+tgEb/Fr9ibH8Z1iFADWEioWUuAJHa
 KPNEZiPik1fvng6re+MXa6FXvx//7jgkIOW+0w+EITjD2XoBffao0gYVTK0tyFq4R/oD3KbsoK+
 qFSt1AsRPaXT4xn4LQ46GANxDtOE+spGUjhzyTdIpeDVE2lDW6XKL+p4WuWm75SfhOmcutQ5oFU
 1qkkx+HqngKTokamqdqM/cAfFFT+I6mP8kElLF/yT2wUkaAvYvva81mUZiqIiJ4gXj4ukL5PuQ0
 lcW/6bAPTr8mwhKYucA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Hi Vijay,

On Tue, Dec 8, 2026 at 4:33=E2=80=AFAM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
>
>
> On 12/3/2026 8:53 AM, Loic Poulain wrote:
> > The CAMSS CSID latches the ARM architected counter on every start of
> > frame. This series uses that time to stamp the captured buffers.
> >
> > V4L2 defines vb2_buf.timestamp as the time the first data byte was
> > captured, but CAMSS stamps buffers from the write master done interrupt=
,
> > once the frame has finished being written out to memory, which is about
> > a frame period late. The hardware value is free of interrupt latency an=
d
> > is directly comparable with CLOCK_MONOTONIC, so it can be correlated
> > with other timestamped data such as IMU samples.
> >
> > Patch 1 adds a helper to convert a CSID source pad to its port index.
> > Patch 2 adds a CSID operation for reading the counter latched at SOF,
> > converts it to CLOCK_MONOTONIC once in the CSID core and keeps it for
> > the frame being captured. Patches 3 to 7 implement that operation on
> > csid-340, csid-gen2 and csid-gen3. Patch 8 uses it to stamp the buffers
> > and patch 9 reports the new source to userspace.
> Is it required to handle CSID gen4 that has been recently added in
> camss, in this patch series?

You mean CSID-1080? It's not strictly required, but it would
definitely be nice. I'll include it in the next revision.
Alternatively, if you already have a tested patch, feel free to share
it and I can incorporate it into the series.

Regards,
Loic

> >
> > Patches 10 to 14 then stamp the buffer the write master is filling
> > rather than the one that completes. Reading the latched time at buffer
> > done is late enough to be wrong, with two frames in flight the done
> > interrupt can land after the next start of frame.
> >
> > Patches 4 and 5 are picked from the timestamp support Bryan shared
> > earlier, with patch 5 adapted to the operation added in patch 2 rather
> > than doing its own conversion.
> >
> > Tested on QCM2290 (Arduino UNO Q) with an IMX219 sensor. Over ~1030
> > consecutive frames at 60 fps, the jitter of the timestamp the CSID
> > computes, measured as the residual against a least-squares fit of the
> > frame cadence, against the interrupt time it replaces:
> >
> >                          hardware SOF    interrupt time
> >        median                   43 ns            356 ns
> >        p95                     113 ns           1135 ns
> >        p99                     139 ns           4901 ns
> >        max                     181 ns          10680 ns
> >        rms                      60 ns           1123 ns
> >        cycle-to-cycle           72 ns           2658 ns
> >
> > That is 19x tighter in rms and 59x in the worst case, and what is left
> > is essentially the 52 ns period of the 19.2 MHz counter the value comes
> > from.
> >
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> > Changes in v4:
> > - New patch 1: add a helper converting a CSID source pad to its port
> >    index and use it instead of the open coded subtraction (Gjorgji)
> > - Patch 2: group the SOF sequence number and the SOF timestamp into a
> >    struct csid_sof and hand a consumer both at once through a single
> >    csid_get_sof(), replacing csid_get_sof_seq() (Gjorgji)
> > - Patch 2: document what csid_timestamp_to_monotonic() returns when the
> >    architected counter isn't driving timekeeping, and note that the
> >    counter width and rate are kept in the CSID core because every
> >    revision implementing the latch shares them (Gjorgji)
> > - New patches 10 to 14: describe the buffer the write master is filling
> >    at SOF time instead of the one that completes. The write master done
> >    interrupt can land after the next SOF, in which case the buffer gets
> >    that later timestamp, and with two frames in flight two buffers can
> >    end up carrying the same timestamp and sequence number. The CSID now
> >    hands the frame start to a consumer as it happens, and the VFE reads
> >    the address the write master is writing to tell which buffer that
> >    frame belongs to.
> > - Collected Reviewed-by tags on patches 3 to 5
> > - Link to v3: https://lore.kernel.org/r/20261127-camss-hw-ts-v3-0-e4b6a=
d98ce9c@oss.qualcomm.com
> >
> > Changes in v3:
> > - Dropped the v4l2-event patch and with it the event timestamp. The
> >    series now only changes the buffer timestamp, and the SOF time is ke=
pt
> >    for the frame being captured rather than put in the frame sync event=
.
> >    Reporting it through V4L2_EVENT_FRAME_SYNC needs the core change and=
 a
> >    decision on the raw-value field asked for in v2, so it comes
> >    separately.
> > - New patches 5 and 6: implement the SOF timestamp on csid-gen3. Titan
> >    690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, so patch=
 5
> >    picks the register per SoC before patch 6 reports the value.
> > - Patch 1: fall back to the interrupt time when the CSID has no usable
> >    clock snapshot, and keep the first SOF of a stream on that fallback =
-
> >    the register update arming the latch is only committed at the frame
> >    boundary that same SOF signals, so no counter value is captured ther=
e.
> >    As a result the stored timestamp is never 0 and needs no fallback of
> >    its own.
> > - Add measured jitter numbers to this cover letter.
> > - Link to v2: https://lore.kernel.org/r/20261125-camss-hw-ts-v2-0-24c95=
5e43d75@oss.qualcomm.com
> >
> > Changes in v2:
> > - Patch 2: read the latched counter through a new csid_hw_ops operation
> >    and do the conversion once in the CSID core, instead of passing the
> >    time into csid_sof_event() and open coding the register read in ever=
y
> >    CSI decoder (Bryan).
> > - New patch 7: report the timestamp source as V4L2_BUF_FLAG_TSTAMP_SRC_=
SOE
> >    on the SoCs that can track SOF, rather than leaving the queue
> >    advertising V4L2_BUF_FLAG_TSTAMP_SRC_EOF.
> > - Link to v1: https://lore.kernel.org/r/20261123-camss-hw-ts-v1-0-7b62d=
da6d7a9@oss.qualcomm.com
> >
> > ---
> > Bryan O'Donoghue (2):
> >        media: camss: Define timestamp registers for csid-gen2
> >        media: camss: csid-gen2: Report the hardware SOF timestamp
> >
> > Gjorgji Rosikopulos (1):
> >        media: qcom: camss: Add csid pad to port helper
> >
> > Loic Poulain (11):
> >        media: qcom: camss: csid: Add an operation to read the SOF times=
tamp
> >        media: qcom: camss: csid-340: Report the hardware SOF timestamp
> >        media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on=
 Titan 690
> >        media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
> >        media: qcom: camss: Timestamp buffers at start of frame
> >        media: qcom: camss: Tell userspace we're using start-of-frame ti=
mestamps
> >        media: qcom: camss: csid: Let a consumer hook into the frame sta=
rt
> >        media: qcom: camss: Stamp the buffer the write master is filling
> >        media: qcom: camss: vfe-gen3: Report the address of the current =
frame
> >        media: qcom: camss: vfe-680: Report the address of the current f=
rame
> >        media: qcom: camss: vfe-340: Report the address of the current f=
rame
> >
> >   drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
> >   .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
> >   .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 ++++++-
> >   drivers/media/platform/qcom/camss/camss-csid.c     | 145 ++++++++++++=
++++++++-
> >   drivers/media/platform/qcom/camss/camss-csid.h     |  44 ++++++-
> >   drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
> >   drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
> >   drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
> >   drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
> >   drivers/media/platform/qcom/camss/camss-vfe.c      |  73 ++++++++++-
> >   drivers/media/platform/qcom/camss/camss-vfe.h      |   4 +-
> >   drivers/media/platform/qcom/camss/camss-video.c    |   2 +
> >   drivers/media/platform/qcom/camss/camss.c          |   6 +
> >   drivers/media/platform/qcom/camss/camss.h          |   1 +
> >   14 files changed, 424 insertions(+), 37 deletions(-)
> > ---
> > base-commit: 9bac1a31a7d2c1b9022913e52adffaff63c0784e
> > change-id: 20261123-camss-hw-ts-e0297adb69d9
> >
> > Best regards,
> Thanks,
> Vijay.
