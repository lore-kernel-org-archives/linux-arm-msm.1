Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078432;
	b=Fce1QHLs2eopdurB31XXz2nod91liRb6lfVvoKdZfI587TshZceqlQ3Y7D4Ko9wrcOki
	 BdW5nVNbHTifQnBMS+j247f2KjWIC+Fw/71MPFBk+ViDSDqA4cue3BPErr3KSLvT7W5JK
	 7rT55RGTBHKh3RHWQwyf/LNbWJxDWRpDDrRiu2aPyK5NpXuefN/1C3wkWW6pNdwmqBMsQ
	 K0PAaEUx7OlgeGZcstV9kC8TMzprKntLobKIIR/uviBNckCpg5Eap0RoheeDOIh09OC8c
	 WPhqCsRtwmL1A9Hayhppa9kijbpelybcLknzR8UgRn6SQizOgyiAbqKZhDI45jOXbKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078432;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
	b=Z3cHEGjyDB48cgt4QCZxGHyYIUEumvr9hIw1/dCoQJmyc435jJVBLuFYH4ErHgYQI2cE
	 lo2SHLZggKEYnzHzt7ReSjA9Yz6hxtbxcDkF+usCAwkRnSRbjjvXcdtJ4QYZ9/jnkJvIG
	 hYVV9TJayWwgLU29w65capjb6I7qQ39q7TzfMs18nVcR90te/FDej6Bvq3MUJnOGl4nMv
	 VSdAPjtGWCwuM+qIPMBkuqUyF2H1WOlq37T4uPDUEe7YzLynFrm7DIaIUdZNnOxwAS5Le
	 hp8gUJk2FG2x6GynJng28vFARL2FwDNxxF+oTKD5ESpTM3l0HTIxZ2nr3/pLYQD/L3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TVJaoZTZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D9B606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D9B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BQsv+j3S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TVJaoZTZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQB5E4082920
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUCo
	njf2lTII=; b=BQsv+j3ScmKvX6cTpjfREU+l3o98SDgirY+n8N+lfM9LxJ4eM5v
	OWEGWtyAX89WCCS/VeczXAsYnZS4Uq9Nk0C7ljGKJM1sHbYefQVB1eV9ZCsXMLJT
	9BM8ZZpkcezUrXstyR4tsI2rUGdPy0opDanpeFXUbFN6y4ShAr9FKGMBwb+z41LC
	YyKS8IWyodsLZjzkbEOJnsFghtUzeQ6qt5JZxNpz5zgqF2PdRJRFGyhH8Pp9vzKv
	YUu3DNSEOADIv9RENFOBxqJwfz62elGJrtEayJn9q1Ga3aV2sVWJCr3DSFbTNDrO
	uuWaB5CaXICsU72vA3XaUVYped1BFy5WlAg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98udagtv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 22:40:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so1123074885a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 14:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796078430; x=1796683230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=TVJaoZTZcPZ1phNqEVOM4hG7w98ndEQHvVQzmXhJsE1EXEBtOYor5fKDqdYySk/mby
         dotauxe9cil9Q16JeIEWrsi4A1l4OfEr7WDo261QnXGc3eKNq7kYkaN1vstxjhKBTGfm
         ko7NEj/kmFYIzthHD9XCQwAq46tx7X1YpM6oFiYkrPjEc0PZjZI+9aHPj2Sn951Rtnn2
         CAydw/llKwl9H6fsE9KAVutYBUUpQZI3yYAEKJC4uUC0BXQlj07bAa8pSyeNIcj70Aqr
         ssm5MXnkRVJUBNj904gesBSvXWaj5/0OA4IgdKNbRtqnHNXboGgcXtsjdNUz15/5fckS
         J19g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796078430; x=1796683230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IV5KP2kFg37VY9giXGuFf/rCi7TXj7HTUConjf2lTII=;
        b=rXXGiAvx9Kji020W1f1KCwCd7CYWuvDQ5hy0vq27MEXYBmRORnFZho8fxfdJmzQIfV
         D8r2kZuLxbrjUb4jk5BqRN7ytAepdiAhFfuYgpabPSP7PQ6cZFLdNzG263YsE0GYLJ0O
         wUDsa357DT2RDcyM63EDiOx8OOuyLrACBy6SUcN8d2E0PU1RRusS24sn+s3pqNnWEZbw
         ChCGpvRpDcBgG/eBLzK08upGt0k3LUtGUVEqr5wnidPyaLh0tFSAtJTnHQMrqU3TOUBU
         Bl3fVk1zLXVMJqvmYlSTYN2x+SS7TUyQmD5MTmEfqABxlyygEgw+/cRFk/RtImWY3Lww
         EuCA==
X-Forwarded-Encrypted: i=1; AL+hErEmMGz0JM/ecm5FvH74Yy1qRt8ZHYfhJ5Am829me7tOcMNl8ri37iJw1VTJVBj0eVh12BFALEnX8iBWUc3P@vger.kernel.org
X-Gm-Message-State: APuU4Z8ccK3Urqud/ZGFl9zRtN+jLU6Pa6gi7gU1JWdcWISyWrNN+D6W
	fFxJCoNaSgf8DpMi8Xis/AYVY9Q0MLJfqCGjpaOOzO9976dB2AkdUctZE6izNe0/pl/9sysM/lr
	gvNu7IUxaQ0TLbgwbj4zaD3g8lmDwj+hnXLyOhrEwJ9M67f9dbtJ1IlJLxTcdqHQ+/3RV
X-Gm-Gg: AZFdTZealWlGWHJ8YxLr7sjG211HXftA3r8ZPOhMNI75e85ZA1ITNPDMenbDeXyBH6+
	bh8Fc2W7EGnPnkD2WcsQNxln7t1NCDX+NFI1VJuDPEP02TWNb28uLrImqsSN4BMtKt60lZqPW3J
	YQySdkPxcI/Hmh9+N4Z6++xIF9u6WL5Qqo065cA2Soy/jVqQBa897C1B8QQOKRrppJZEWjYy6Kx
	BrLOrrBDl1JNbdlQJKayGOK6ah8C2smAFyFqRCb+luTXSBv1IA3GQkwZoaZQjiu8V6fMqaANnwQ
	XcA4aQ+W3QIq7g5IxwkcQl3ZbyaX9Ky5RZoh7YMjzYzawFgS3i7+sR/++gO8wksGOBlA725m5zB
	45QCZyNEKKo+g+xcsfx5ZLgmpMNMIJ0lA2tIgIdt/HAbQqEQ3Qk5wd+fJtgFpcxMR
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id af79cd13be357-949bab188famr6789293485a.46.1796078429386;
        Mon, 30 Nov 2026 14:40:29 -0800 (PST)
X-Received: by 2002:a05:620a:2610:b0:947:920d:3408 with SMTP id af79cd13be357-949bab188famr6789289185a.46.1796078428793;
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm66697503f8f.1.2026.11.30.14.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:40:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Mark Brown <broonie@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] soundwire: multi-direction stream API
Date: Mon, 30 Nov 2026 22:40:16 +0000
Message-ID: <20261130224018.20359-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX8LIKdzYgZbh6
 axwwu/HkSkEZtmmjuFpglZuAZqHB/6uH2EDdR+D/suA1YRCxo+nGuKQ5iNBkXVniVgk2oGzdj4m
 g/EeFzRakl6UFQoWxG0G+75jxXWFs6Y=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0dfb5e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=tSXitxaNE1rt3D8SdI0A:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX60I0t0iAowub
 2WbqAJCDDdxZML7ccSN3TyatPzczYYUiDI9/Amr97uzs5WLozhmPzx0mV4hHB7C9zhUMx6IU/12
 84EgpoMTAg2l/PX9j3gsteZLalvh2lwcuf7sC+7UUDn2kXyb6+BO6JhLg1p8uRI++kflLxNVB+u
 ywr3flMjB8Bx8fTykoR84gSApWY/SAF+i4ccfCfHMq6/OfgOx6ctDY8AGX5Jte6CRK8Y3qpNUp+
 jMywwRgB7qLP44X6sRYxC5d8W9nEyq/HhVTR4zWo5lPn6hsygmCMP8zqLeZwuzRJOhLY4X+SQXy
 rhl8u7r68CQaZ6J6o3yEv7uzSkds8u6Fy4e4/AmUTbTFumSE7Ka9f29VY4rUXC4OvpdPR0YtKiv
 ie6iO8lh+2GY5BMEHWj3DQqidj6K/kbamcjLzOj3QR/h4zcXHmxq6fxAXb+Xmra4rPzrLzByczO
 RdmWZzHx4y+DBe2WAoQ==
X-Proofpoint-GUID: 5t7LyOQtzxzvftiST0Em9eICVwzfGLgC
X-Proofpoint-ORIG-GUID: 5t7LyOQtzxzvftiST0Em9eICVwzfGLgC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300091

During Speaker Protection patches for Qualcomm SoCs, Pierre suggested
that we should add support to multi-direction in sdw_stream.

This patchset is to start that discussion on how these apis should look
like.

Some SoundWire codec-codec links drive more than one direction on the
same BE and the two directions are coupled on the bus: they share a
bring-up sequence and want to fail or succeed together. The first
in-tree case is WSA playback plus V/I-sense feedback on the same BE
(DSP speaker protection and thermal/excursion feedback).

Today callers like sound/soc/qcom/sdw.c hand-roll that: call
sdw_prepare_stream() / sdw_enable_stream() per direction, open-code
rollback when the second direction fails. The branching lives in
every driver that wants a multi-direction codec-codec link.

-- DO NOT APPLY THIS PATCH ---

This RFC proposes a small first-class object for the concept, so the
coupling is expressed in the type rather than left to caller
discipline:

  struct sdw_multi_direction_stream;

  void sdw_multi_direction_stream_init   (struct sdw_multi_direction_stream *md,
                                          const char *name);
  struct sdw_multi_direction_stream *
       sdw_multi_direction_stream_alloc  (const char *name);
  void sdw_multi_direction_stream_release(struct sdw_multi_direction_stream *md);
  int  sdw_multi_direction_stream_add    (struct sdw_multi_direction_stream *md,
                                          struct sdw_stream_runtime *stream);

  int sdw_prepare_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_enable_multi_direction_stream   (struct sdw_multi_direction_stream *md);
  int sdw_disable_multi_direction_stream  (struct sdw_multi_direction_stream *md);
  int sdw_deprepare_multi_direction_stream(struct sdw_multi_direction_stream *md);

A group with one constituent behaves exactly like calling the matching
sdw_prepare_stream() / ... directly, so callers can use this
unconditionally instead of branching on dai_link->multi_direction_codecs.

prepare/enable do all-or-nothing rollback: on failure at step N the
earlier streams are torn down in reverse order. disable/deprepare are
best-effort (first error returned, all entries walked) so the bus
always ends up quiesced.

sdw_multi_direction_stream_init() exists for callers that want to
embed the handle in their own state (dai_link drvdata) and avoid any
allocation on the PCM hot path; _alloc() is kept for callers that
prefer a heap handle. Both expose the same lifecycle entry points.

Patch 2 illustrates the shape at the call site by converting
sound/soc/qcom/sdw.c. qcom_snd_sdw_prepare() and _hw_free() lose their
hand-rolled rollback and funnel single-direction and multi-direction
links through the same code. Patch 2 depends on the WSA
speaker-protection series for the multi_direction_codecs dai_link
flag; it is included here to validate the API shape and is not
intended to land through the SoundWire tree.

Open questions
--------------

1. Future: coalescing the bank switch.
2. SDW_MULTI_DIRECTION_STREAM_MAX is set to 4 - comfortably covers
   WSA+VI (2) and leaves headroom for future TX+RX+companion-amp
   topologies. Let me know if a different ceiling or a growable
   backing array is preferred.
3. Bank switching.

Build-tested and exercised on Qualcomm X1E (Glymur CRD) and Lenovo
ThinkPad T14s Gen 7 with the WSA speaker-protection series, which
is the first in-tree user of a multi-direction codec-codec link.


Srinivas Kandagatla (2):
  soundwire: stream: add multi-direction stream lifecycle API
  ASoC: qcom: sdw: use multi-direction stream lifecycle for
    prepare/hw_free

 Documentation/driver-api/soundwire/stream.rst |  50 +++++
 drivers/soundwire/stream.c                    | 202 ++++++++++++++++++
 include/linux/soundwire/sdw.h                 |  39 ++++
 sound/soc/qcom/sdw.c                          | 113 +++++-----
 4 files changed, 353 insertions(+), 51 deletions(-)


base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.53.0

