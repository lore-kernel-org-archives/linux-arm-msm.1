Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247948;
	b=G8PiqPzNct0By67XnodPorMfSfSh75ocaR8st1nGW4GtCZ75VrO35oVLhCGVpzU6hQP0
	 fAXKz/3DSc5v2NxELa7sClyxM6UouTUEzMRUm2cTUKtCM9D0vxl/HSOFNoh3G19uKpKiA
	 6mOhG6/n/ar9fzmaRJvHXPRS1lKZ+ngLdBRU3SipHvsbl8oWRsQ670JgIQv7uErJK73Ec
	 jloI/EPiEd48PPetCuGUTUF4/1tHkKT3+nEp0mPnBWaCjvJPIPWtlJlsd1Zyne0AUWdT+
	 y1RE2vt9mt3RdpsF17LdEK/oqUClOyDSW/abrpGTVz2o0EZgrHWj6WttR3fLiZ7sIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=c3eebc+EjQmzg3LRQOg+wWDhgv8qxOUyEcDgBW2Foo8=;
	b=q8u/41imzPgD3MmJdLI8Q/nCVKf2X+/KiRiPmxH83HROaEGJFmH0H18+7ziWnvvxANw2
	 eEEVzYm+RtIttS9iDQRjrj6aBxWmipqcXu+0YpVzVkPkxEFp3G2tE23AvAPPTAd78ms/f
	 CgEeQ+dgXW+PJmKU/yLDDFWjLzSBTMWvwCAqbMRDRIRo4gCElamqwThukkdrrcNm4IMvX
	 gBHAVeMaMJE6bNOIjQ/8UhMc0f5cSu1JToObbNu7UT1Zaaowh6Dfc9PSFm+ziE2ogxYwD
	 bkes84utJXRQDSRS7ycfjiBQlo0Hg8bwGaU1nV+cs40R9EWvm1Q8Oi0KV7MVMfTrKww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAIYOJsZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1xeVY01;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463CB606A68A
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 463CB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mAIYOJsZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1xeVY01
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJrJ3345140
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=c3eebc+EjQmzg3LRQOg+wW
	Dhgv8qxOUyEcDgBW2Foo8=; b=mAIYOJsZGpcfFT3WQaUq/AZTzB2CaXfyYHa8Qg
	qc2DnePlYhCGbcHMwhWejUQjrONvmL6AYLLNV9yQg814/BA0ENm0ck1UuEJNwZr1
	mww3sFMYhkYkBM3V7OgVf9qXW+agtBZalaC7bh1I26FfmVY40St7c/J1UqGs0lbM
	c5Gr9FcBV3TD56audYSquD1JvSBAm2HmmnKA1m/oz16b75B5Mgm9GE5haBQMbLm/
	XXMNmKOju/o3JsG9dByBeKc513u0pbEl9G0UbOfMGvLB02hckCRp7SMWdq9cc6nK
	8qmKSFfpUdtRsbQBM8JMtxCXsIlg8Gc9WBb90LsOx1DkNg2A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr4n1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso2010232a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247946; x=1797852746; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c3eebc+EjQmzg3LRQOg+wWDhgv8qxOUyEcDgBW2Foo8=;
        b=P1xeVY01vErbMDByuUJFiuwTNC0JEwm80wJ+T++9qaWw8K768EjwUkVnkH0EdgREg3
         CXIBcWoNrP0/5+flapBKnxN4NhFi9+mR3OoY74BRqnz7oJx+MQZ59p5qPd9BcmGrfA/0
         inP8z/FABJO4HnQLlH5s9s/ky26OkIpfMArWPO7vcvEAUwjk9zA/DfG4JWe0wV9yXlLJ
         njw3F6KHXBjuhe+7yFH9H4Y/lRAZyKbry44YxUfj0vqLOC1tyyQKXDE7ZkzwkHVrU6j6
         ujafYsntIVpW8qjer/36umnDXv1ag93OPP9zriV/iZm5oSWFa3DPpT3brCLriFDrLnfe
         0mXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247946; x=1797852746;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c3eebc+EjQmzg3LRQOg+wWDhgv8qxOUyEcDgBW2Foo8=;
        b=MZk4CxR/+dhzDdHT3N/S6AQOVptixQUZuglqewsDTwA2HNoPeXLlXDdSaUwXlfT+rm
         U4+ClFpqyTfvjgQYgRO6GuXwMw98VKTG77jA2xNVCs4CiuwDKvJFT39YG2z+Wjd9S9fJ
         C3vUV8NjxIlEoFp2MA1hHAjTLrneK1Eamz3bcBBVR4xC/8y/6fx0bFqPLinT1Qd70VHJ
         xWwIDCkZqhXnzRHQx8U9TcgKCUnwlSKaYZQxx8WbEwgxBdUn0F5QTRkThMM83UjsHRm2
         iqWW1WHbrEOEBHuso0uHtIa6/SVrRAWBeI1HswNTM0KtBJaqGdqnNO/P+W77UHei9rE0
         ifQg==
X-Forwarded-Encrypted: i=1; AL+hErGwY4BtuqI0Wp3p3ACF2o/f5rIHVXfTDGM7z2qQV85xhIU513UvJ5zCzht31wKpfZFng69tUjatIu3A49q8@vger.kernel.org
X-Gm-Message-State: AB4q+uFIonbh9PJGR3v6jNDMROSQgAYpmkwERmQnom+kM1hu138zPXQx
	KNpDHq1+GjRrTqY8HLuMskc6Mh/qOYP1bsuvIhl/+49RPTbxsSlGIKZ7kmLiO7bNRp/UphYDyEM
	ENebxix9QQBJPdrpF72MRTSIPcmiruvxXUQVXqexUMf3SZ21xmdypCQcqS2Am9svO9V8OJIv4Ym
	Q4
X-Gm-Gg: AZFdTZe5Wc6S2mSLnSDycIWM2939rqy6limFVaHf+D3rrTtGg366DgnyGVYUXGUi0vV
	CnpFpoldJz4OCJIte8cYwex92oLsi2A6un3XE7jdYUDdViJK4J/Ul1wCoxhsgVd0nMX3RJJMQl9
	eECiHVPSSrySN8MQS2N7qs0lP5O0wevbGKBHrblUjIv76VzixvuvSq7yzsAXSokEkeCUnd9Xd9N
	PZuEda8r4gnG5TsvW/0yZGbJQwbgjwZHgaoBnRp4uGAjOwgNrqpTo/AN925aPDBBErauwM1d5bN
	4A6TD9sooRNLgBQ+ixDlzyTpRJdkyU9GKuTBu/zPmDtoxu97IERza2cWmJBYflzu7lZ5kJvpfZe
	7E+BLRi9I6GNZDFf7y053BfFPdRqfz+MtRzEqjkZGfJ0Ngk/joeTtsfuunQIy8QoVQNSsVxOMUv
	AGQ8ptudOTplbr
X-Received: by 2002:a17:90b:314d:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b8dd8d9e26mr3768291a91.40.1797247946038;
        Mon, 14 Dec 2026 03:32:26 -0800 (PST)
X-Received: by 2002:a17:90b:314d:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b8dd8d9e26mr3768276a91.40.1797247945563;
        Mon, 14 Dec 2026 03:32:25 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:24 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: [PATCH 0/4] soundwire: qcom: Recover the link across an audio DSP
 restart
Date: Mon, 14 Dec 2026 17:02:09 +0530
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALnTH2sC/x3MwQrDIAwA0F+RnBeo0lbYr4wdrMY2UHQk4DZK/
 73S47u8A5SESeFpDhBqrFxLh30YiFsoKyGnbnCDm62zI2r6oqqgUKyN5I+ZS9hHbBbTQt77IcQ
 cJ+jBRyjz785f7/O8AJSppuBsAAAA
X-Change-ID: 20261214-sdw-ssr-recovery-final4-v1-dbe7770acfc5
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX12+V/y7b4wep
 +3ZaO9wCNK7ZIR8VDGAFHMmFuS/Iv284W6aftCKlLN9/TTVrx5pduPy7GQrNtXeAIiM+rnQXevI
 FooYWT9P64OfY1AHkBWEQ8Gee/RO969LQjUvrySiOEsrmxCBg5kolSPAEudCToe4sjamjjYkUP0
 LZ3BZTwJIPoXPssKkgbvLy5Vms0po2CeMtrmBISeuYMiafV7w/JP6SQcb1y0F8fgAu1xDmg+Zd1
 z4CW5aylrRoBdxvrMIo7IKDqq5hEqIsWdzFjxdAn0S31FH3w3Vc75s2KD2VINqB80vTHge7uK7q
 b8xir6qY80tfHajtbv+B/yPhZBJz36kahdrEKoue367wOEUZXUDQh1SXx6RNXWvmK4MwtL6YgES
 X/TjNXgCyx7CxOwHJbn5oLSPcR9FupzVwIn4B3vTvbP0FVFy/15l3nD8K1RjEcaeVvZn/e2yLgZ
 Xwt7oYDYuHqPojiaz1A==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fd3cb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=KmShO1DXN0xU1ZKBWt8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 8eliMYgvB3owFnbNfRvW7qSe4sg6DknW
X-Proofpoint-ORIG-GUID: 8eliMYgvB3owFnbNfRvW7qSe4sg6DknW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXxYYmXx+c/M5I
 /WJxpY87ELov35sv3EIVHH/y6gfEAlfOv+HGe1JeR+JnE0W7V//wZTIo7A+8lJ45mb2ndT9M3zO
 p2eB23T+cAV3mkj9FZDtVij6f0LqWtI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

On Qualcomm LPASS the audio DSP owns the clock and vote controller that
the SoundWire controllers depend on. When the DSP is restarted the audio
core loses its votes and the controllers' register blocks are reset. The
controller devices are never unbound, because they are children of the
SoC node rather than of the remoteproc, so nothing in the driver notices
that the hardware it is holding has been cleared.

The next runtime resume then takes the clock-stop exit path, which
assumes the controller still holds the configuration it was given at
bring-up. The frame generator never starts, every later command on the
link is ignored, and the link stays dead for the rest of the boot. The
peripherals are still physically present, but restoring the codec cache
fails and the sound card does not come back.

This series restores the link on that path.

Patch 1 reprograms the controller when the frame generator fails to
start, reusing the bring-up sequence that the clock-stop-incapable path
already performs on every resume, and only enumerates again when the
peripherals were not parked in clock stop. It also invalidates the
address page shadows across that reset, since the reset clears the
controller's address page registers that those shadows describe.

Patch 2 extends the same health check to the command FIFO, which can be
left full even when the frame generator does start.

Patch 3 reclaims the command FIFO entry a bus clash leaves behind. The
controller aborts the command that lost arbitration but never retires
its FIFO entry, and none of the three interrupt handlers is able to
reclaim it: the clash handler only masks its own interrupt, the overflow
handler needs a command pushed into a full FIFO, and the command error
handler needs a command that completed with an error. So the entry stays
and it is a later transfer that fails, not the one that clashed.

Patch 4 lets both recovery paths fall through to the existing
clock-stop exit instead of returning early. Controllers that do
support clock-stop genuinely entered it before the resume, so every
attached peripheral still has CLK_STP_PREP set and needs the normal
per-peripheral handshake to clear it; returning early after
reprogramming only the controller side left that handshake unrun.

This series is stacked on Gopi Kanala's SoundWire PM series
("soundwire: qcom: use the current PM macros" and its two follow-ups),
which it depends on for the runtime-PM state it recovers.

Recovering the whole audio path also needs changes in the ASoC qdsp6
drivers and in the APR/GPR bus, which are being posted separately by
their authors. This series does not depend on them and applies to the
SoundWire tree on its own.

Tested on a Qualcomm Glymur CRD, on the kernel this series was
developed and validated against (next-20261209 plus the ADSP
remoteproc restart series it recovers from and one APR/GPR bus
probe-ordering fix the audio path needs to come back at all): a cold
boot followed by four consecutive audio DSP restarts, with playback
and capture exercised after each one, and all five SoundWire
peripherals attached throughout. The two FastRPC userspace services
(adsprpcd, adsprpcd_audiopd) were masked for the duration of this
testing; an unrelated fastrpc driver bug independently reproduces
when they run and is out of scope for this series.

Ravi Hothi has been co-developing this series with me and will stay on as
the technical point of contact for it after my upcoming transition out of
Qualcomm; he is not acting as a subsystem maintainer here.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
Ajay Kumar Nandam (4):
      soundwire: qcom: Reprogram the controller when the link fails to resume
      soundwire: qcom: Reprogram the controller when the command FIFO is stuck
      soundwire: qcom: Reclaim the command FIFO entry a bus clash leaves behind
      soundwire: qcom: exit clock-stop after link reinitialisation on resume

 drivers/soundwire/qcom.c | 120 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 96 insertions(+), 24 deletions(-)
---
base-commit: fb314170b04246a8735cfb0b0687ac92441c02a7
change-id: 20261214-sdw-ssr-recovery-final4-v1-dbe7770acfc5

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

