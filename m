Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247804;
	b=uXfzF7fuM/BNd7AcU/tTOMD67s6Ad/SCwTLCw26UeMClcAW2McXFstP+SbMshlhY3REo
	 6jxQpfdQRQ3AsoUvQJIzQVzl5cXopuMVZsUVJaGyiADxOzdUBVuL7ICEQ+/xnbRc75A0/
	 geurtk+wko6rHYbXG6ab2jjiAHBYdz30MCV1TeMyMn0JaA3upPCXLQIbGHoqaMEdzOQZX
	 YUWgxGH+v9DEDe/KD2w1QGXJYypehBO15DV/KkNy9gRgkCeLxFBZ7aTS/FodX1OkzAfDa
	 ha9NGDM6yRB0mjy/9+GqVh1cvXbpEqbWhoIM5xLHCjpjjRtmtH7tHAFmbzS/NXu7kLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sH68b7Ju/tNrAkLA2PUABAlTYbViQRHMwE22BpnerEk=;
	b=YNofK/a3/udds3NQwRZU7XRbNp9EyhPbjLRare0s5CCA5CTdv8yD8783IXgrTLo7bhYs
	 J+MZKPu5Mk3In5XwnYyge3D77UX7puUQoqF7090i4KuZ2C7VvRQHHNSuc31keU1qccBl5
	 2/r1k7U3aP/5DD5VHh3vs2VeOZwthFeAPzwWnTdj4vwH3SPGDogh2Eaa+YpLcxSGltRf1
	 adfGHkUlSdpoGIBWn8/VdzjumOGe5WTzAwCDSPXtHsaNwMQExmJmQJQwbWb1+oEWlEseK
	 NE7BoqfSmML2TGGv5EY8dd8SL5L/GrN+HCrXqxWniG11qox45EJWaAZ3z5bpJOSSHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vce662lm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awCSIagT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E9F606A6A8
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E9F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vce662lm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awCSIagT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGdA1079057
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:30:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sH68b7Ju/tNrAkLA2PUABA
	lTYbViQRHMwE22BpnerEk=; b=Vce662lmqQBhCl6x65WtWLAcHnPvgkSLs8vpgn
	BO8qXaannigbgG8RZCMNKpsg7jOqbTU+XLBBYxS22pHygZ75LAuuYekgR+zoJv81
	4z1oTpYgv4lxcTSR+mjQCMtqggf6aTqBOJtoAlM2YJI4SUSEepqGW5BNKGWyLz3A
	oucruB3lEoh2k1Mf2MCljXcHKx9uYIGETGfl9nQfberyRVJ1G5cyfDUs47Ralgz6
	Ft4O0VGTMnPGplPeHe3PT6fWGm0isJlMWbtqR8rgwhd47HZXbv3o6xMRKlwE63s8
	uk2b8m3VbhRAs0kxSn3dAPgdnrWY7wfCT774KXcijg2qCufQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr36f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:30:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso1924221b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247801; x=1797852601; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sH68b7Ju/tNrAkLA2PUABAlTYbViQRHMwE22BpnerEk=;
        b=awCSIagT6sGosoM4QBsds1iWjlyNptjEA+W+Qzk/0f/W6QyKbhkJdAEZs+G9NvXHWD
         W//cZ8x0AxkBXzS4xYYQ6w4ODKtDVVk/BnkHGzGl8NUdq2DtEV94xhGwyTeO2rL21jip
         Cf3YbpYvDV/BD4dz4E7U91090Rmo2u7fPOhiyd5m82YSI+UpYcRP1BERG+6AF3qM78Gm
         mtqZA+lb8Dd/FqYpGIR7f3Fu957f+gFzo84ywh4VnZyHVDitmcms/b3lMWG8tETrAfhW
         yyO95sMf0Ko7zdpquUB5BqN6sfhhNCANdcHuz31NbTi0M9TDck5rtaYVDobh3grtjq7+
         M1fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247801; x=1797852601;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sH68b7Ju/tNrAkLA2PUABAlTYbViQRHMwE22BpnerEk=;
        b=Ebm+/o44vQ7WB5Kko23oiem8LHq3tudYZpV6RbU9m8/qdtxKawoZ0XeDTfq0Y+rbuQ
         Kdps+9t5COqdOsQeV86U3+RDa1RbDdig1wq9VRLGfa9CBA3IQwbkRR3ZZHnr+gHk2cGa
         E3OfMsUUgKhP+UX9i2QWV/c2YzLl69kfIVdHMpukM0OQ9Qp6ClRJbb0scTu+HJSLqxjH
         U+tdD2JYaLVhMww6IZZo6lmfMlnYFQiUEyrn+WDD3W5VjKaDFflXIQtqK0YIt59hh4IK
         kuYr0GyPDfU9qITLef3jeBF78MrMjIaeJtxid7diifUnmpxf30wy9P3Y5uGweQal6vuO
         doTA==
X-Forwarded-Encrypted: i=1; AL+hErEkIcguWyifOkXplunsgGDegDu4SxZw8QEDJFBJcMZ84EMQJ+CMPhaUcY+A/cgNszCJrWDUaZ1OmSSYdE8c@vger.kernel.org
X-Gm-Message-State: AB4q+uEj6ONi46a+t5Dxmv1x+oDLI7iNpSzmavIvbUjAkr8HhfTwZnO2
	iivKfgA1rJssxQr/KdeVyyhDNbX2EqYnYaUvEuHBLqsu6wfClCj3/xjWk0KBmfDJ8kxYAwIM7fh
	SqcyzY2coeBS5+7NkMKbbV5RyFVVA047u88lMwnfNaxDHq/Liy/f87Yirvb+X0S2tRemk
X-Gm-Gg: AZFdTZd8GYwJfqVuxQLazbp3ORqiVCHd/wQsAoz0UsIwXKljy5EM40fuAhAv5r3RnOQ
	pvyQqRYTA/Q81eL8dpuO4drftjvSB3u4gZHJDYVFAAg1KQh1ZRW5gPZEI5MpKRn0cnS/D2GG2L8
	AV6yWw1yIUmbJ0cRzUL3A/w4h4wfFGAcVw/xJQUdjxxaeFnH4NgRptW/ZtVp7Oru8GqnlKPF+60
	6WaD4aubw3ceNaItoHTO9dl4bLIGQ3gpkC8e05UGxeXAia9kOyYPigE+jNIrKdvU5xb2Sx38ikf
	1Tsf67h/1XobnBhDXaYLuaFx0IGeitXCh4uF0rye+xZR7Lq331oPT1+3ze/0I9tHl0F0vYT/1b9
	vuO13hFjZjv98hI8IMyKAMQYwjfIk11w0LX5pqTck/OaczRV8HQzEly/WRmEvDnOdPa5jXgeJRb
	Y4P4624SZLAEIC
X-Received: by 2002:a17:902:ebc2:b0:2f0:3278:706 with SMTP id d9443c01a7336-2f49f56531dmr44749265ad.54.1797247800968;
        Mon, 14 Dec 2026 03:30:00 -0800 (PST)
X-Received: by 2002:a17:902:ebc2:b0:2f0:3278:706 with SMTP id d9443c01a7336-2f49f56531dmr44749145ad.54.1797247800404;
        Mon, 14 Dec 2026 03:30:00 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f9dsm40861595ad.23.2026.12.14.03.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:30:00 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:59:44 +0530
Subject: [PATCH v2] ASoC: codecs: wcd9378: defer SoundWire SCP init until
 attachment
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
Message-Id: <20261214-b4-wcd9378-defer-scp-init-v2-v2-1-cae48890a012@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACfTH2sC/x3MQQ7CIBAF0Ks0s+4kMjQVvErjAuFXZ4MNGGrS9
 O4Sl2/zDqooikq34aCCplXfuUPGgeIr5CdYUzfJRWYjxvJj4j0mb6+OE1YUrnFjzfrhJuy8Q0Q
 w3oZEvdgKVv3+++V+nj84oSCobgAAAA==
X-Change-ID: 20261213-b4-wcd9378-defer-scp-init-v2-898ecea193ad
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX/Q/mQFGW5bed
 0SJwgDb0iGDSIhvYZ+8QK1Ns7Xk7+6gsi6WeX5gCdTk9hdsgEKPAH7VgUJXISxFe43QVV+lwDLC
 D1NwwwLgyJurAXSyuXFqR/99nCI+Lm6F8VBbQGOzTMrw8qFzrjBJe56omHcCJFerLYXoHeZMNby
 ecbf4CdFzJ38Qez2rj74yWn7tww9bVbkRR9rNy5Kzdr3gKt0upD0gevCb0fE/JOlpdxI/jzul2d
 1XyUve0njs2ZR4tdGRqtsVv7Io67Aj+zly15dwnSqnNwxMLthxG+Mw9arzcCb7QKicFrLLbKIm4
 nt7DgL5vZG7xYQKAgDEQ2eQUA63qrtIHFYeYx1ujpP7beMDhcKLx8CDK4ExwBsSwlPDnM2mnXzV
 fEXV4+o2twaR78orXwVSWPuSEp/zSoCMH2PkG+5BJdme4UYaghuG75390R1svYntsynnc4l+n1r
 TKX/wz5kA2umiUASGcA==
X-Proofpoint-GUID: Red4BZAjgKBjU4TnxenhgKiwOem99ORo
X-Proofpoint-ORIG-GUID: Red4BZAjgKBjU4TnxenhgKiwOem99ORo
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd339 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cmHqJOT_sddvE-juKAoA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX7NzIrQy89xnP
 Z4GGmsebxEO6ZwiscOAj8gVEeXxmv+TYh/m5bpJ3x+Vvi8UkntH6pY7wMbK37Kh+Tm86WvHaeCu
 uQRqiHpbn+lvmNeFEsMdIq3YcXCWgM4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

wcd9378_sdca_probe() called sdw_slave_wait_for_init(slave, 5000) to
gate two SCP register writes (TX PDM clock-div bank-1 shadow and
SDW_SCP_COMMIT), waiting for the SoundWire core to signal that the
peripheral has completed initial attachment and enumeration.

That wait can only be satisfied after the controller has started the
bus and handled the resulting peripheral status change. When this
driver is already bound at the point the controller registers its
peripherals - a built-in driver, or a module loaded before the
controller - sdw_bus_master_add() reaches device_register() and binds
this driver synchronously, on the very thread that has yet to start
the bus. Nothing can satisfy the wait, and the probe fails after the
5 second timeout. When the driver is bound later instead, by a module
load triggered after the peripheral has already attached, the
completion is already signalled and the wait returns immediately,
which is why the failure depends on configuration and load order.

Move the SCP initialization out of .probe() and into a new
update_status() callback, performing it once the core reports the
peripheral as attached. A flag makes repeated notifications
idempotent, and an UNATTACHED notification clears it so a subsequent
attach reinitializes. SDW_SLAVE_ALERT is treated as attached here: the
peripheral is reachable, and the core leaves the status at ALERT until
the next reported status change, so a driver bound while an interrupt
is pending would otherwise never initialize SCP.

The core logs a failing ->update_status() and carries on rather than
failing the probe, so on error the flag is left clear and the next
reported status change retries the initialization.

Fixes: 0c30b8ca84ae ("ASoC: codecs: add Qualcomm Tambora (WCD9378) SDCA codec")
Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
Changes in v2:
- Correct the described trigger.  v1 attributed the failure to a
  controller unbind/rebind reprobing the peripheral; the actual trigger
  is that sdw_bus_master_add() registers and synchronously binds
  peripherals before qcom_swrm_probe() starts the bus, so a driver that
  is already bound at that point waits on a completion that the very
  thread it is running on has yet to signal.  Also drop the word
  "deadlock" from the code comment and the notes below: it is a 5 second
  timeout and a failed probe, not a deadlock.
- Drop the four-state init enum and its mutex in favour of a single
  bool.  The core invokes ->update_status only from
  sdw_update_slave_status() and sdw_drv_probe(), both of which hold
  slave->sdw_dev_lock, so no additional serialization is needed.  This
  also matches the plain-bool pattern already used by rt711-sdw.c.
- Remove the claim that a failed init "remains retryable on a later
  ATTACHED event" as a property of this driver; state instead what the
  core actually does (logs the error and continues), which is what makes
  the next reported status change retry.
- Treat SDW_SLAVE_ALERT as attached, so a driver bound while a
  peripheral interrupt is pending still initializes SCP.
- Add a Fixes: tag.
- Rename the stale WCD9378_SCP_INIT_* reference in the comment, which
  matched no enumerator.

This remains a single, standalone fix in the wcd9378 codec driver with
no series relationship to other work I have sent.

Two other wcd9378 series are in flight and touch the same
wcd9378_sdw_ops initializer, so whichever lands second will need a
trivial rebase:

  - "ASoC: codecs: wcd9378-sdca: enable MBHC jack-detect (GE 35)
    interrupt" adds .interrupt_callback to the same struct; the conflict
    is purely contextual.
  - "ASoC: codecs: wcd9378: add non-SDCA (mobile) mode support" replaces
    wcd9378_sdw_ops with a new wcd9378_slave_ops that already supplies
    its own .update_status.  If that lands first, this change needs to
    hook into the SDCA branch of that dispatch instead.

A possible concern considered and resolved during v2 review: whether
the SDCA class driver's boot work, queued from sdca_class_probe() and
tail-called by this driver, could run before the deferred SCP init on
the path where the peripheral has already attached before this driver
binds.  It cannot.  sdw_bus_probe() takes slave->sdw_dev_lock
immediately after ->probe() returns and, if the bus has already
started, synchronously invokes ->update_status itself inside that same
critical section before probe is considered complete.  For every later
status change, sdw_update_slave_status() takes the same per-slave lock
and only calls ->update_status once slave->probed is set.  Both call
sites that can reach this driver's update_status() already serialize
against it under slave->sdw_dev_lock, so the deferred SCP init always
runs before (or as part of) the same probe/attach transition that lets
sdca_class_probe()'s boot work proceed.  No ordering guarantee beyond
what the core already provides is needed, and none is added here.

Link to v1: https://lore.kernel.org/r/20261203-ak-gt-wcd9378-defer-scp-init-v1-1-33d834e8d307@oss.qualcomm.com
---
 sound/soc/codecs/wcd9378-sdca.c | 81 +++++++++++++++++++++++++++++++++--------
 sound/soc/codecs/wcd9378-sdca.h |  2 +
 sound/soc/codecs/wcd9378-sdw.c  |  1 +
 3 files changed, 68 insertions(+), 16 deletions(-)

diff --git a/sound/soc/codecs/wcd9378-sdca.c b/sound/soc/codecs/wcd9378-sdca.c
index efbbeb3dc721..f4aa807d8dbf 100644
--- a/sound/soc/codecs/wcd9378-sdca.c
+++ b/sound/soc/codecs/wcd9378-sdca.c
@@ -29,6 +29,13 @@
 
 struct wcd9378_priv {
 	struct sdca_class_drv class;
+	/*
+	 * Tracks the one-shot TX PDM clock-div + SCP_COMMIT pair, which must
+	 * run once per attach session before any port is enabled.  Only
+	 * accessed from ->update_status, which the SoundWire core always
+	 * calls with slave->sdw_dev_lock held.
+	 */
+	bool scp_initialized;
 };
 
 static struct sdca_entity wcd9378_sdca_entities[];
@@ -1012,24 +1019,11 @@ int wcd9378_sdca_probe(struct sdw_slave *slave,
 		usleep_range(20, 30);
 	}
 
-	/* SCP writes below need the slave attached. */
-	ret = sdw_slave_wait_for_init(slave, 5000);
-	if (ret)
-		return dev_err_probe(dev, ret,
-				     "slave attach timeout: %d\n", ret);
-
 	/*
-	 * TX PDM clock: bank-1 shadow + SCP_COMMIT.  SCP survives PDE
-	 * cycles; one-shot before any port is enabled.
+	 * SCP init moved to wcd9378_sdca_update_status(): when this driver
+	 * binds before the controller starts the bus, waiting for attachment
+	 * here would just time out.
 	 */
-	ret = sdw_write_no_pm(slave, WCD9378_SCP_HOST_CLK_DIV2_CTL_B1, 0x01);
-	if (ret)
-		return dev_err_probe(dev, ret,
-				     "HOST_CLK_DIV2_CTL_B1: %d\n", ret);
-
-	ret = sdw_write_no_pm(slave, SDW_SCP_COMMIT, 0x02);
-	if (ret)
-		return dev_err_probe(dev, ret, "SCP_COMMIT: %d\n", ret);
 
 	/* DT has no DisCo enumeration; seed the descriptor here. */
 	if (!data->num_functions) {
@@ -1049,6 +1043,61 @@ void wcd9378_sdca_remove(struct sdw_slave *slave)
 	sdca_class_remove(&priv->class);
 }
 
+/*
+ * TX PDM clock: bank-1 shadow + SCP_COMMIT.  SCP survives PDE cycles;
+ * one-shot per attach session, before any port is enabled.
+ */
+static int wcd9378_sdca_scp_init(struct sdw_slave *slave)
+{
+	int ret;
+
+	ret = sdw_write_no_pm(slave, WCD9378_SCP_HOST_CLK_DIV2_CTL_B1, 0x01);
+	if (ret) {
+		dev_err(&slave->dev, "HOST_CLK_DIV2_CTL_B1: %d\n", ret);
+		return ret;
+	}
+
+	ret = sdw_write_no_pm(slave, SDW_SCP_COMMIT, 0x02);
+	if (ret) {
+		dev_err(&slave->dev, "SCP_COMMIT: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+int wcd9378_sdca_update_status(struct sdw_slave *slave,
+			       enum sdw_slave_status status)
+{
+	struct wcd9378_priv *priv = dev_get_drvdata(&slave->dev);
+	int ret;
+
+	if (status == SDW_SLAVE_UNATTACHED) {
+		priv->scp_initialized = false;
+		return 0;
+	}
+
+	/*
+	 * SDW_SLAVE_ALERT means attached with an interrupt pending.  The
+	 * peripheral is reachable, and the core leaves the status at ALERT
+	 * until the next reported status change, so a driver bound while an
+	 * interrupt is pending would otherwise never initialize SCP.
+	 */
+	if (status != SDW_SLAVE_ATTACHED && status != SDW_SLAVE_ALERT)
+		return 0;
+
+	if (priv->scp_initialized)
+		return 0;
+
+	ret = wcd9378_sdca_scp_init(slave);
+	if (ret)
+		return ret;
+
+	priv->scp_initialized = true;
+
+	return 0;
+}
+
 int wcd9378_sdca_runtime_suspend(struct device *dev)
 {
 	struct wcd9378_priv *priv = dev_get_drvdata(dev);
diff --git a/sound/soc/codecs/wcd9378-sdca.h b/sound/soc/codecs/wcd9378-sdca.h
index 6ddae9da395b..da7c70c923bd 100644
--- a/sound/soc/codecs/wcd9378-sdca.h
+++ b/sound/soc/codecs/wcd9378-sdca.h
@@ -11,6 +11,8 @@ int  wcd9378_sdca_probe(struct sdw_slave *slave,
 			const struct sdw_device_id *id);
 void wcd9378_sdca_remove(struct sdw_slave *slave);
 int  wcd9378_sdca_read_prop(struct sdw_slave *slave);
+int  wcd9378_sdca_update_status(struct sdw_slave *slave,
+				enum sdw_slave_status status);
 
 int wcd9378_sdca_runtime_suspend(struct device *dev);
 int wcd9378_sdca_runtime_resume(struct device *dev);
diff --git a/sound/soc/codecs/wcd9378-sdw.c b/sound/soc/codecs/wcd9378-sdw.c
index 52295e7646cf..1ca0990d520d 100644
--- a/sound/soc/codecs/wcd9378-sdw.c
+++ b/sound/soc/codecs/wcd9378-sdw.c
@@ -24,6 +24,7 @@ static const struct dev_pm_ops wcd9378_sdw_pm_ops = {
 
 static const struct sdw_slave_ops wcd9378_sdw_ops = {
 	.read_prop = wcd9378_sdca_read_prop,
+	.update_status = wcd9378_sdca_update_status,
 };
 
 static const struct sdw_device_id wcd9378_sdw_id[] = {

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-b4-wcd9378-defer-scp-init-v2-898ecea193ad

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

