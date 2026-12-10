Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897403;
	b=PTVGfbwS8X+T2GKCiv+8F9p9xxiS7BfxFwZCP5zd0sQYWhaJF8dnB445ClDhIiqO7RWj
	 omAeVLUog9+bg8Yhf4GoSv0tpnaJGt8+CERbs3e/Gl7dSIdKRTErfRwXH6IshiNK7hGEv
	 SSNt0PLN345WXRCzgD62tBh6vbJE4L8BEqkFjKkdV0QSVTgjqysdCDxU/es0CzwLKHdLj
	 V3sxi6t1RF3SqXNhk6vHpgTuPZtdX4oGQpLS+lP38km+L1veLVxu64mle9RScnwDFfaOC
	 3KlCJN6e88BQke9PCzkzzifB7p0PE1o/I6V9r1nZ1iNrGGhVbUb/r/ZxwtCNAgtjZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qvQnU9sVi8foI2z79NIJwjvl6M3rxgkFTu05ec46IHc=;
	b=rBrIDRRvEYL0Wn7bL0PCciAvDzLOc1oxE1vr0UrLA36aoSssVzndzSEzo20UVY7VT+dL
	 sPT2SU7r3LomyRvhH1vVth9UoMNhohe+I3LNjk+p+SmC+cKbxcfzPVRfzHjkpPKt1SzcT
	 5htA82i1CdyA6gd6blAl0yNFs1YoSFRTUFaVt9DpQ8EaBVwjYRNr5485TAYp+xx0l9DDL
	 rTJM4Rb0S7EJgdeClYw5qeD8WKCTJ6D6MxhTK2RQNIcFJTFl7ldlolrHAnoXv1DklNlCx
	 0N3nZLzQ+Fl4wIWiOpfc4egSCQfYE0k1ZtLBFFgzo+X65yqxaWPNDnpbfvLU0PzOeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpJ6BV36;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FRXXO+Hk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2B3606A69B
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2B3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpJ6BV36;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FRXXO+Hk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCS63749405
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qvQnU9sVi8foI2z79NIJwj
	vl6M3rxgkFTu05ec46IHc=; b=jpJ6BV36XEdhlVHKz4ebTjbirooDF8uH/Yz1mu
	ZEGyEl0H9Z1cfQ1hlho+VbKRM3fXUFCaADW/NWrYx3ag8/jAKZ3fEAet1UzIWduv
	87jbnZ6KyG3f14EoEIxZmVaxu7qlKs59dQO3g4dkH/HnbCEjpjcxwhr99tSBp+BG
	7ztOeo/XZRSDpn3Z+k9bTixtRL3Dq9p6FBjtYJOhvR46D5seX/pJ1LyJDLJJZYLn
	anVWVxrKe7ihsanWl9+RX9GrierKTVU2202yQR5LDwUF9GPKqCHU3Jq+ooxf8cQe
	6R9MbRsWtocBmOUSIw/stlQ9sak6/EBrNJDkdx/FuFIcA8IA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgmtd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:09:59 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1657215a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897399; x=1797502199; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qvQnU9sVi8foI2z79NIJwjvl6M3rxgkFTu05ec46IHc=;
        b=FRXXO+HkxzqxwzZMoM9MaJQPcd4muVqTh4OxCGuo8yiwXBwt0BIa+YboiyenjnOz75
         l04LggkQK8iyd2jr8b4IC8kr2GqDxKJOfGQ4REUd9C4i6kC8NrYDAub7J1HGQ4tbQeA6
         /ufk80huD3VP6vsyDbA0g94S+P0tVXD23cZ2glfYdqdQJo1YIrzPwvsRC799pWPecSL4
         U3uee8PEMaCWRF2n9NTCFzQKT9OMEYX33x964rBaMZpk0NglLvsGYsHrZ1PlFpYLlke5
         J2eFvkJDIBabR9ylBh6S/pj3i15YliBm2xI9dQvLdLNWpxRXya7+v5hkYoPo9mqI5eT9
         hwPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897399; x=1797502199;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qvQnU9sVi8foI2z79NIJwjvl6M3rxgkFTu05ec46IHc=;
        b=JeA0Y6I0PuLFCA5Y5wt1wL5QZg/eoqwTgRiYxakL7u+UvYyLQGvkQcNrr6SeiO0cO8
         6Xf1/7x4Ga9aJfODxTTmDRuiTIGHV+av9cgfRFSCLV2zPDE4yZLfOYQ4wXLAQMGWsG/s
         f5fXB4s8r6L/D/IbtxG3jyKHDdKSnmudFc/Bk/24WErMYMfaj09X+ZZGplRCt9AdepBb
         G8JO558EaQoOM/jUv8rijtAc3FpZInBcMi48pGHeT5CSV1LDpdY524DyirHV9hL7VulA
         nZxOcrdXufQzP8n6xgZQ9qugvFtXUbhGPFK4PJtYuz9AQQ2gNC1ZtipqwrMypzAVsknb
         wRKg==
X-Gm-Message-State: AB4q+uHOwhvoLU2/CChB1OJAdWL3FoEjudD16NgKDerwzgcn1LgV5yLa
	lfxKefylDhzKmvU+bP14XJaJ+K0YzqZV6aSXYHKgTeE9+9JlygKJUFDpfcY11lpuUdW4s9pJt83
	FgjSgfjskjbWwyWYkGTb+I/onGMZHnDXVcc0047P53GtHEvNbb7xyZdxzkbMjG0L+yMss
X-Gm-Gg: AZFdTZdUOMn2CQ8L9gkb5XZcld5sEgcrB/E3FoBoyOKe7+7A094aeRhjpDzi8chTR9V
	Uv0mYm4TJNcTfeBol8SNz0C6TUKKXqy2aVNWSbP5AmlxmSnqfHr/mwhGQ2yQ778LUeNPVPr1E3V
	qISk32qNQnclK2CQb7hJyQqM7GGmS9MY+gUQIypiTD2orEVQ/8Mmtc0XzhbqSNrDx5PYcplF4WZ
	8CaoUmeuB10qHGG37VZusredQMwgDa4VSlZa1Fw2jLylJXzdhmfIYNfjsDu34snr8vGaJPPsr0o
	FV3igrEgI47g57fObT6D4dytmehRKbFQFZim2NDSFKzDAxVI/Jp8TWitvW7c2XxyBkkCvk029aU
	2cK7fpvmNix/1nX6ksoxr7aas9fXWF610MaCoKMew4ulPmJw6g1Pedv8UB3I=
X-Received: by 2002:a17:90b:2f4d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b86f864f6bmr5770436a91.67.1796897398940;
        Thu, 10 Dec 2026 02:09:58 -0800 (PST)
X-Received: by 2002:a17:90b:2f4d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b86f864f6bmr5770407a91.67.1796897398413;
        Thu, 10 Dec 2026 02:09:58 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d398a1bsm3382830a91.8.2026.12.10.02.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:09:58 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: add multi-domain context manage ioctl
Date: Thu, 10 Dec 2026 15:39:53 +0530
Message-Id: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHF6GmsC/yXMQQrCQAyF4auUrA1kQp2FVxEXbSbVCNYyGUuh9
 O6dweXH4/07uGZTh1u3Q9bV3L5zRbh0IK9hfipaqgYmjoED4djjNHjJi+AnSdlwDTjZpglJOBJ
 f+0jEUP9L1ja09v3xt//Gt0ppQTiOE4wn/+B9AAAA
X-Change-ID: 20261210-b4-fastrpc-mdctx-v1-fixed-0c2602546002
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX4U7JHA/MjO6c
 PrgL+QLLk1yjV3yp88pIsl0OCt4GWz3AJjdSkrnRNJv7Z1fiDY0ched1wgF8O6i+n7qQwkrkrT8
 mz+IxzaYESdvSsLWMDKmoU8WM6/ZWYJZKfaGdFEC3MPAw2lUBvnvQizIUTg0O//KEnbm5NwFXlc
 7caatQUu1IDb5fglRv8xwhg1RyWtcG0HGC2dvJy7H8KrqxnxSkUuHFjwZahwXUZ+DSrHA2n3K2m
 ujNEEczu1SoGl9d6APfv+Y4su4ROmCsmpSTSvMcjQWkuMAkTJOLzJgDdZUhticWAunhDPSmpC79
 +8wt2U6lOUvMrmDcqO/UYzQvNGWVO/U3chXWvDvZF/sHNbumRtJpOYYwZxEDDwHP/lahuzBQcgL
 vX1XqorMIXdJPoc2A82U8aw9k6y3mamabH4ga1fSLpBX920MqQ45nvcmvwP1Em4WGnYSMPhPJ7K
 krJ64hnkCOQ5IDEdXUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXx4dPtQFLIQEm
 9IsN1/cSglSxGwgXyl3hVoReOgJT+7Jtb8D6YRi90zAHSaQ/lg8UXb5b+zXcPtep82tAFVS76Y2
 idJCZ+9tg+wHANaLd2ZNgSE1yJxONj0=
X-Proofpoint-ORIG-GUID: PnDmGCU5ubPplpH3sFVU0mptn64fJ98k
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a7a77 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Hd9Zl9E929xAm0mkfwYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: PnDmGCU5ubPplpH3sFVU0mptn64fJ98k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100040

Qualcomm boards such as Nord integrate up to four NSP cores. Those
NSPs have a multicast widget: fabric hardware that lets one DSP write
be replicated directly to the local memory of several peer NSPs,
without the write ever going back through the CPU. That lets an
application split a single inference graph across several NSPs and
have the pieces exchange data between the cores they each run on,
without round-tripping through HLOS for every hop.

The multicast widget's resources, such as its multicast id slots and
the local memory they map to, are shared hardware, so before any NSP
configures its side of the widget, every NSP's resource manager has to
agree on exactly two things: who else is in the group, and a single id
shared by all of them (the multi-domain context id) that ties their
individual setup/teardown calls together as one job. "Who else is in
the group" is just each peer's hardware instance id — 0, 1, 2, 3, and
so on — that's what lets a resource manager tell its own multicast
configuration apart from an unrelated job's. The multi-domain context
id is what lets the resource managers on different NSPs recognize that
a setup or release call arriving on one of them belongs to the same
job as a call arriving on another, so they configure and release the
widget in lockstep instead of racing.

This series adds the kernel-side piece that establishes that peer
list and shared id for a group of DSP sessions: a multi-domain
context. An application that wants to split its graph across several
NSP sessions creates a context listing those sessions as members; the
kernel assigns the context a single id and tells every member
session's DSP rootpd who its peers are. That context is intended to
become the handle userspace passes when creating a dspqueue, so a
single queue can be set up spanning all the sessions (and process
domains) in the context instead of one queue per session.

Add FASTRPC_IOCTL_MDCTX_MANAGE, an ioctl whose "req" field selects
FASTRPC_MDCTX_SETUP (create) or FASTRPC_MDCTX_REMOVE (destroy). On
setup, the kernel allocates the context id and sends it, along with
the identity of every member session (instance id, physical id, client
id), to the DSP rootpd of each session.

Patch 1 adds the per-session instance id and physical id this needs.
Both can be derived from information the driver already has: the
channel's existing DT "label" property (e.g. "cdsp1") already encodes
the DSP type and instance number, so derive instance_id and phys_id
from it directly at probe time instead of adding a new DT property.

Patch 2 adds the ioctl itself. The caller identifies which sessions to
group by passing their already-open fastrpc device fds; the kernel
looks up each session's instance id, physical id and client id from
the fd rather than accepting them as ioctl arguments, so it can only
ever register sessions the caller genuinely holds open and can never
assert the identity of a session on someone else's behalf.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Anandu Krishnan E (2):
      misc: fastrpc: derive DSP instance and physical id from channel label
      misc: fastrpc: add multi-domain context manage ioctl

 drivers/misc/fastrpc.c      | 417 ++++++++++++++++++++++++++++++++++++++++++++
 include/uapi/misc/fastrpc.h |  22 +++
 2 files changed, 439 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261210-b4-fastrpc-mdctx-v1-fixed-0c2602546002

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

