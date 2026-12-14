Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247122;
	b=csPPqf6wzSXLWvGhNwMOP/ueoEDr0YqME31CHSb3oManbQ7CK+nBX+77n0QuieFPaHw5
	 mz19V4x497OK/xjwtKRVhBWeG+I4jHD+irNhoPaOd3IDBUdjIXSaSFra3eZqb07N5s0bN
	 7J26veyUuuiNQxrRkJRbgR6okdL6LQ+fmToc8XnjPmEAnaoju3T9b8nrUoLEIjBqfnBAg
	 4QCHsHOFh4PBx6pDZ8JKECNQib6HvHZNNncNPsnu50lm/SOAiywTlhp8feCxbi9zYhe2n
	 z1+ZWPliUBPboxWmnVJtQB0TEptjtXPvvcU8JMt4n96xqb98BP8gjmQpelxha8aMiow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
	b=IY6FecSryGCdQ4YGOJnaeMpHt+yJFpQwqlQNs+xmGJdAVcp1ueV1JngkKM6jKzM0q8N2
	 q/rVE+AMVAcTTQMNjtn0tWI2gXzOjo1T4pcufRHyVwhTCJJzbuJbCIo4/2ReSXNcgJdsf
	 uSstFfCRbrJK2vc6cVyGyW40bBTc3mBbgbVoxFPtYQjvrjeQEwvGla8kiTWccQvem3dtF
	 nSq5Kzr5hMY5uQ0mcxpu6dA1fSa1bNRbIYHYdBZOZ6SQFQbZS5cdohmGajHkd95xN8gKT
	 J10YTCNuEFS4nij9AQUkFK00BzWwu+um9e1gFNpgHGaNOpkTVFGx+7cllWXvIeVRf1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORIv4G0I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0gIEmW1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B8560A382E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92B8560A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORIv4G0I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0gIEmW1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKmT1079082
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=; b=ORIv4G0IPFFQuZkB
	hsnHKMxwDuwAb6AT8ftIrcjHeED5QKZiYGbG+ZOiIEZnh6tSayl/8T64u0J/V6SF
	iLRNN+cFUvL0Ypf3B+unJjyaeVa+RNM/MBgYK1hH0gpJAdZDJQa8qBzr6Vy6rrDF
	n0dprqKoJKFjZD0Y3LTwnW2eVrL9Kaye3x9S9UR9PX0IYDKFks3M7p6JaJ9ijR5A
	hSz5Twm7Zr3TrV+wrj+KHKz2l98FJZsWNvr8p6mOJjHxcj3sctkMOCUeQURO/+Re
	/N0H9ntTz/2hykeuIFQvJy3U3MjHwm3ZdVwToX4RGkV3squ04BgzMjOfGlp2hbeO
	PLsyww==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr21h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:18:40 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a12a8e371bso903177241.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247120; x=1797851920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
        b=I0gIEmW1O9q93XcBINUwW73QLN0Iqb43s2p8LcHt5zr9sHiuE2B0INU51yLgj5cfDg
         97AzYPnVcKGm/o31Vclip+3e27zOB3MR3osBnozxMCxMVNOk4QEBrfycJ1olf4WOLLNW
         iI2HIspxAqSPif0r8x+mpsrnw8WErx6wpuYMHPmbRCGgt2w8TBETtWkh3U3P8KUH2mV2
         /U5Ex1nnPRLas+oCqFUCoGlbvK71I2Em4sh+yh9EVEI3JnN0KBDCs0QDwduo9tXVr0wA
         b+g+Bka2cJT93YXPVIsT3lzDtRiVM/T1eMa2qzASQXWRuRPSXqc66HVHgrVHbwn7MNUx
         W9Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247120; x=1797851920;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaDH0Ehckhp6ff11vHcs93johRyER+3G6szKE3bRAfQ=;
        b=P6k8A2rYSEjiQcK1MCrGoGz3eaO/1xgqEAXraEGBcgLO9gSj/1iXT8o6rq/jhMBvO7
         Iz/fRXacJeM3XvmOoiOWFq4JUK7ByDDEk9SNF53bziK6uAbOybHGNEkASuEC5SFQsHCp
         aaIdOkjcZ1xFqXYegDCuWeh/ZpfDmfAKSqmrFUXvQIWoRkJC4F0W7fX8jAksxPKBPa5V
         kl1K3mgLRD4yPIg5WZHW/uB3Y7nV2o808LdegqU0AxDxKHvwhIZHSxW/vku/5YdqPnj9
         rq7RnAyJVngetVLEf9DINpDPhDMoW2kTJs2ka+vT//sUZs+5QtFhYFOJ6zKxh6r0P9BZ
         hnLQ==
X-Forwarded-Encrypted: i=1; AL+hErEnA45vcWgkaO3+CvSDGo33oMBq0+lRM6HykehGxlleusKLdjkIyrcNSH3P7lNos0pME+LOlfW4Nx2PEiL3@vger.kernel.org
X-Gm-Message-State: AB4q+uGz8/Hsm9mSyDsjxzBJhOcK4doKi+CYhoG5P9t10YbT6OXmlzjX
	yj70GATNQJcF5xdzPibIjm0je1bFHaYJpwABxiQRXtzjK53g4WlfagwiJ8RoaY/KlPDmBSyjQIq
	N+4FPZj9PT58CwfFuKiBwSxC53unwzl+aio/uxIa7VU+kIglzJo4LK1wPilA7vmRADolt
X-Gm-Gg: AZFdTZfnf8A8CU8Oz/iCXJ3nogniLalz2K9H4oUUFiAvSE/BtI9mhBfcC/FGlZxkY39
	VENJYz/3tEOi4sTpIKwAU/Zq/ZJO1XadO7UAxRRQufy5+Dwylh3ZDF3dzCMy/+2dROhGr8kOboF
	k52LY0c+a9E1FTMoLSBAagaHaoftiR6vtJggL0ygNU7JWVxvriiyst17J6bL4MR2gtzWyLDKeBW
	io2qjFcYUAPinFHN6erZ2su7uyKpQRVXre2M0bEb0BpcnuRDgJXX9W6EXW9IL3W0i/pqqfSA6CR
	LfenGZW787rj6MJ0A1jVuZxr0IIoHk3DJp410WnR9+N3N5wi7DVBHH0jHl6rjoMrJHbVuFNVA73
	m6/RibqIL83Jkm4DwmnZb93nBB4WjEVGtrmB/2O8bIo2mPjE29TXG0HJWElv9ofp0M6ksdzGyGZ
	6139/N80Jn
X-Received: by 2002:a05:6102:2c8d:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7db890b62d3mr2818252137.37.1797247119715;
        Mon, 14 Dec 2026 03:18:39 -0800 (PST)
X-Received: by 2002:a05:6102:2c8d:b0:7c1:5862:a97c with SMTP id ada2fe7eead31-7db890b62d3mr2818237137.37.1797247119064;
        Mon, 14 Dec 2026 03:18:39 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:38 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()
Date: Mon, 14 Dec 2026 13:18:21 +0200
Message-ID: <179724681406.601956.4670668749805470663.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261103-spmi-pmic-arb-fieldprep-fix-v1-1-405bc58b5565@oss.qualcomm.com>
References: <20261103-spmi-pmic-arb-fieldprep-fix-v1-1-405bc58b5565@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX4yLjfn4txfVk
 YEgKs2iut8vOyjNfstkLT61S4kfM0z1j66GqWiIqiahSw2w9yn5y/7lenvshmc1no5zpItjapGo
 Hfh51TuNU+V1cyywmSCIg5s5a2Q708CDOP0lc1mWGjQ4lxRxfDG9JtNk/UGMyLYb8AzUhcAp/jW
 aF8HY8prWVSiFtsFCkorGtHHJy6bELkHuzGYNLrtGS2ja/M9yqDOx/FEYoxMvnDaRnyafmo6O31
 5DQaN9ym92zkmQ8HTuNjitkqqpOI1GiZP+RskV1Dt4b+J4SZDpmHJaBN2crBGtnAiEBt7IF9dVq
 0KvINXx7sA5e4e2KpJ+kIK647fMwJsXwW6Ugx7epPp9k1i/MjXOYJllG6X+9oiLl74AHjPIb9bu
 QtV6WGIM1K4Yelit2Kh0YUeH/A5/RbcP99LPAjgnk7STCD00RBH8+4ufInThm1XxW/3mhHYU//h
 GdmLUoI0kqDevcZgdjg==
X-Proofpoint-GUID: btQk3SY8Dbu0fIkpWZMm1LYlAdaj5RX2
X-Proofpoint-ORIG-GUID: btQk3SY8Dbu0fIkpWZMm1LYlAdaj5RX2
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd091 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=tneeOE9LGEv44RvnWGAA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXyRApwa/Teps2
 3DINndpCuHnwvyv1d6yjFVs6HPXX19Kf3g1Z7g7ir38KzKlf5qSCIT2Z240SoUCxLbw718ltpv0
 fOEZMwhr2FPK8dHgwvYd5kBz1DnogQk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Tue, 03 Nov 2026 15:35:16 +0530, Jishnu Prakash wrote:
> periph_interrupt() derives id from ffs(status) - 1, giving the compiler
> no source-level guarantee that id stays within the 3-bit range of
> HWIRQ_IRQID_MASK before it is passed to spec_to_hwirq()'s
> FIELD_PREP(HWIRQ_IRQID_MASK, id). On targets where ffs() has no native
> instruction and is expanded in software (e.g. MIPS), the expansion's
> internal handling of the "no bit set" case lets some compilers prove id
> is a literal that overflows the field along that path, even though the
> enclosing while (status) loop guarantees it is never taken. This trips
> FIELD_PREP()'s compile-time "value too large for the field" check.
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: bound id before using it as the IRQ ID field in spec_to_hwirq()
      commit: 2851500a1d37446a531835102b6ab247c4d0d375

Best regards,
-- 

Abel

