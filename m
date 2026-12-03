Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307977;
	b=bGjmRnMhyS8Rsmhk0SuslcW6XdPb/C+LETmwCEflMMMddPu9zETEtML5ovZj9icThlKU
	 0Ai/TsC92K4+2X3V0hG/jLx3s+Uu6pxTLaaHlG+5EKydgZkwjdP5+2DrohB2MZqR08zCb
	 yyPKYbZQiwKQH7gXedvoGg3no2VV80hmAZxMQYx7km2uILgfTJ27x0zh7kYQgKz2vGH6k
	 +atOObIyN9t+qJOvZwck/ljCJQU+HkcTow65NIKhbMEsWd2q9NoaeZV5SGyZQpcKYjUFQ
	 A00vib8fOvKTZeuUP9ltKsfVGVVZdKtsl6w0veoIlo9+vgqZ2yy84bjSQF5vFurcUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N+hyZR8wChJGPfzegyJN/htex9vAhWOBx2//pt68KGs=;
	b=bUutm/c7MFcd1pTqRbM4Xpu+StsOs5f3wX+vuM2mkyr3q6u4nPyn61nxqfGaSeB8Orj0
	 qlu6IrzE2IWQ22EPfa/3GXEvpamuw5rfSl3QEGXyo3Gam/rIrpCrY/F8Cr/N9XweWANIV
	 du4St4JKj62f/VIvMZLByT9kPbeLL6IgRHEhvl5MQEBP/Iz80Ra9/iCkUYicmxNbfnyS7
	 bXIb04WmuPPweCTlx8aEtjf55b67vkVbbt5/J+spnLgkICxXm40WcoTJMJc5gWFwfPnkR
	 +Kdilc730GkZIMpHXY5lc0+R2RHSqfcffmnTD7p1oS+oQ8vzorUMxxUsyYcZvII1flQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXUdzDxS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVvsdnY7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC05B606A680
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC05B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXUdzDxS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVvsdnY7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBNuo1619947
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=N+hyZR8wChJGPfzegyJN/h
	tex9vAhWOBx2//pt68KGs=; b=LXUdzDxSlvm1299Pje6zv4VaBTtn7bRkAcHqIS
	8C6YOvC787SCdbFMY09A2hQEKaioSsw5tZb0iJNt4bP/mjjvX+cZLtXJYCfueo7e
	4imurqRvrUyIrpdFtjbeB4oND8uF75aUFGQdXSSxriLFr3oMwWNJ3zl57rdq5s34
	2e8hunBObykCH0m9SVty5cNPq2l0cpAI7ZSFqr6jeA1PkBFi24rLmMOTCagMxcoy
	B+2e3WdoX3EMxGUv5SHGY7rCK3sUXfSaYQLtrQa6oa6ZSVbxRBqZMUItYrIh7ESd
	oETAG+7G9PrNsaNR85bdRSm1VXNQhDq3qAcpK2P+rCLFqDOg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdty4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:26:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso12270357a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796307974; x=1796912774; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N+hyZR8wChJGPfzegyJN/htex9vAhWOBx2//pt68KGs=;
        b=jVvsdnY7Be51wix6QsQSpwY6LiotAG2atcdM1HpAFNqNuSUdsgjEBq/WjmXDScqXT2
         bgKrWfi3ot5/COMoYTJjiQ3At+voJBJuwLuzajtrYxKq1CQXT9+5+jVIQEwmzN0sNz5v
         oLhMGUR7QDUE94z2LZosnt+qBIRgeXQVEWLm7GnJrqmX5RIe111HRrJkmUe3C2AqmIo9
         MXKw0kO9UplwKzyQdgLBnuDBlbt2WVz1ZQhrgkEAHI0F7YLGvS2vXz5uk+LYIIyZtPgu
         5uINpYk1EzxyHgU8RFULZ08BFfcdYX5nI9fSOeXYPAss5vYVl/9GJcRElSia1hRBzKew
         TsNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307974; x=1796912774;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N+hyZR8wChJGPfzegyJN/htex9vAhWOBx2//pt68KGs=;
        b=XI5mwRWlaYcDM3D+qUR82Y5WMRquN824bmxlQo3CbPgS/0W1yaL0X1ibUWZVco3nPv
         7/HU43c2WtEhGuD7c4zrlcDxyvJkJxVS1yJ5pF5RFM9OCS1qrHsPxmNuHwJQ730RBg4t
         DgLCJxCjUl/zi/JvQJotvpa2tHPa1Hs+NlNnMBMoKfEqH9oQ6GaRoLK+WrN0JiVerxnx
         v7UbtqXa0jxE4HMVmeQt7dnvt/1UC1rGWNhBy8TrYFGm/qTCkdQyVj715Kr9ERKgPiAD
         6iXXp33doBLzhcbYv40UQxIfdKyLMVGnEglntmcRM/Qzo3NRZ/Wn9uEygTJ41rTgtG2S
         FsFA==
X-Forwarded-Encrypted: i=1; AL+hErGxVahY43jT69lvz+NV5a/BEpw0RaTeZCbhQms+CZfPYCK0Kt/5+YARVf4chjtplzuH9YhL+tZzFC2TbJcA@vger.kernel.org
X-Gm-Message-State: APuU4Z/rQFb8t3me4QKEl7Omho8oY1hvBsFH0QhvUjYPox5txCR69Qsb
	w+32UiBGCNPP3tGG/aT7T9xNpZ9tnFyflp4+rIB3UNtxZ3qLsxEHHjEklDxDVdj6fe3rXwl4wLv
	o6HEToz9ao9Vw3ube9CYObTAN6EmhyHkAAn+dPRIbzApFARJf5eF305G5TPAFwDya0M60
X-Gm-Gg: AZFdTZcOYXI8EHEpqgIMsoReqX3M3RYigL37m9/O98VPFILEavFd+62JtkhTr01OsAD
	UeEHIxblnonrnL8OUk+k4OpK2iGWaDW+EEqHRHW3sZhYfojdX5nxhjs/uqNUup2yOOkMmkueJqu
	U5bE98MXzv0/8FuiCgyIbGpqdh/yL2LRirRfg7G0u+mNeQ/J7Fh0iqulTdVTD5k5+cXfIio99Ka
	AFKJrhw4M3mFxFxc+LfjVcWQuwrvTO310txwQImUnuyeUH9DyUz1vPC9+yB6RKW0+XnJ0XivNAL
	8IOa3JW2APy4GtlPlVRi1wWU/s88lfRgqSOnoUAxdn/xUXZGUlck9UN6C6BfOJVbMIhQwk4YXhZ
	I9P/rQFSWbr3A2GukMfABJBUiz93qhHs9TWxZzTxr2ePhXxlftBowKL4wyixEpx4ZcJaff2Oad4
	Nb
X-Received: by 2002:a17:90b:3f0f:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b41c9080e7mr53324601a91.29.1796307973868;
        Thu, 03 Dec 2026 06:26:13 -0800 (PST)
X-Received: by 2002:a17:90b:3f0f:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b41c9080e7mr53324570a91.29.1796307973279;
        Thu, 03 Dec 2026 06:26:13 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm31911443a91.2.2026.12.03.06.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:26:12 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 19:55:39 +0530
Subject: [PATCH] ASoC: codecs: wcd9378: defer SoundWire SCP init until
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
Message-Id: <20261203-ak-gt-wcd9378-defer-scp-init-v1-1-33d834e8d307@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOJ7EWsC/yXMSwrCMBAA0KuUWTvQJBCtVxEX6WRSRyGWTPxA6
 d2b6vJt3gLKRVjh3C1Q+C0qz9xgDh3QLeSJUWIz2N56Y3uH4YFTxQ/FwR1PGDlxQaUZJUvFFAY
 affDOsIdWzIWTfH/95fq3vsY7U91PWNcNaIQ3kIAAAAA=
X-Change-ID: 20261203-ak-gt-wcd9378-defer-scp-init-fa9cb6a631e6
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-ORIG-GUID: yvonm0Rq1qC2q60eaorxD2F2YbMVVu9N
X-Proofpoint-GUID: yvonm0Rq1qC2q60eaorxD2F2YbMVVu9N
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b117c07 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=as1zGdbUlp4f2pkOWIQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXzfgTa4kR9Env
 VmRKN6xFKs6Eb6C+9HxUQQiWeuG/hr5jsiaOnStBoNU7Iy+hPmHcGeCcx6Af/wRXE5eNoJHtHoq
 vfFUgq7S5Q16WIKn+LbHCkV0tOhTVcE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX9X+cAjG4X+Cf
 jEDJJMfMh2q4zLb02WDeJXLwuculA2aojikf4Gx4KjEPFtqLkHGFnzPABXsYH6dD5tKems3MvA+
 pbboX674FMkJkF4kA8QxahyYQ/IyChcs1aU17Uyl7WCcilZpcKZzLUUja6Gg4+i1I1DLVhrjZ1C
 nQA0H3Eiw54T7ha3y0X9KL0d1fNmb5d38AauvZGJzyemf3IVUQ60uEJrXW0Fs+uQmaTEPef7vJ1
 gV3zDdHlRpxDJUlfy02NW1US+lkgrhpn88e4tTm/DK8SvV85ZdGNPUe3ZAQv0SIwRJvBpAYcN98
 i97Vp4crYW3gcEXYDGrFWfDxAiKkSetChrGMhwJ5eMNmiMjtuJtJv5pGN47l9B51RqPmtxztQtz
 PiWv1wvPobgbmrnZJ71YAL06NPoKge5yuG+CqxzIFCFmBQ4oD4od+2OJ8I4tQQbibJBNvhDL2c+
 vR/Y7lpeNJ+ehMSWuJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

wcd9378_sdca_probe() called sdw_slave_wait_for_init(slave, 5000) to
gate two SCP register writes (TX PDM clock-div bank-1 shadow and
SDW_SCP_COMMIT), waiting for the SoundWire core to signal that the
peripheral has completed initial attachment and enumeration.

This wait can only be satisfied once the SoundWire controller's own
probe has progressed through bus enumeration and slave status
handling. When the peripheral device is recreated and reprobed while
the controller is still inside its own probe call (e.g. after the
controller unbinds and rebinds its SoundWire master), the controller
thread is blocked inside this codec's probe function, so it can never
reach the status handling required to satisfy the wait. The probe
then fails after the 5 second timeout.

Move the SCP initialization out of .probe() and into a new
update_status() callback, performing it only once the core reports
SDW_SLAVE_ATTACHED, mirroring the pattern used by other SoundWire
peripheral drivers (e.g. rt711-sdw.c). Initialization state is tracked
explicitly so repeated ATTACHED notifications are idempotent, a
transient failure remains retryable on a later ATTACHED event, and an
UNATTACHED notification resets the state so a subsequent attach
reinitializes correctly. A mutex guards the state against concurrent
update_status invocations.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
This is a single, standalone fix in the wcd9378 codec driver; it does
not depend on anything else and has no series relationship to other
work I have sent.

I ran into this while testing SoundWire controller/peripheral restart
on a QCM6490-based board: wcd9378_sdca_probe() called
sdw_slave_wait_for_init() unconditionally, which deadlocks when the
device is reprobed while its SoundWire controller is itself still in
the middle of probing.
---
 sound/soc/codecs/wcd9378-sdca.c | 98 ++++++++++++++++++++++++++++++++++-------
 sound/soc/codecs/wcd9378-sdca.h |  2 +
 sound/soc/codecs/wcd9378-sdw.c  |  1 +
 3 files changed, 85 insertions(+), 16 deletions(-)

diff --git a/sound/soc/codecs/wcd9378-sdca.c b/sound/soc/codecs/wcd9378-sdca.c
index efbbeb3dc721..b00acae86654 100644
--- a/sound/soc/codecs/wcd9378-sdca.c
+++ b/sound/soc/codecs/wcd9378-sdca.c
@@ -27,8 +27,24 @@
 #include <sound/soc-dai.h>
 #include "wcd9378-sdca.h"
 
+/*
+ * SCP one-shot init state.  WCD9378_SCP_INIT_* tracks the TX PDM
+ * clock-div + SCP_COMMIT pair below, which must run exactly once per
+ * attach session, after the slave reaches SDW_SLAVE_ATTACHED and
+ * before any port is enabled.
+ */
+enum wcd9378_scp_init_state {
+	WCD9378_SCP_NOT_INITIALIZED = 0,
+	WCD9378_SCP_INITIALIZING,
+	WCD9378_SCP_INITIALIZED,
+	WCD9378_SCP_FAILED_RETRYABLE,
+};
+
 struct wcd9378_priv {
 	struct sdca_class_drv class;
+	/* guards scp_init_state against concurrent update_status calls */
+	struct mutex scp_init_lock;
+	enum wcd9378_scp_init_state scp_init_state;
 };
 
 static struct sdca_entity wcd9378_sdca_entities[];
@@ -991,6 +1007,12 @@ int wcd9378_sdca_probe(struct sdw_slave *slave,
 	if (!priv)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(dev, &priv->scp_init_lock);
+	if (ret)
+		return ret;
+
+	priv->scp_init_state = WCD9378_SCP_NOT_INITIALIZED;
+
 	dev_set_drvdata(dev, priv);
 
 	/* No SPMI parent: supplies and reset live on the SoundWire DT node. */
@@ -1012,24 +1034,12 @@ int wcd9378_sdca_probe(struct sdw_slave *slave,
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
+	 * The SCP init below moved to wcd9378_sdca_update_status() on first
+	 * ATTACHED: waiting here synchronously deadlocks a warm re-probe, since
+	 * the controller thread that would satisfy the wait is blocked in this
+	 * very probe call.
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
@@ -1049,6 +1059,62 @@ void wcd9378_sdca_remove(struct sdw_slave *slave)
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
+		guard(mutex)(&priv->scp_init_lock);
+		priv->scp_init_state = WCD9378_SCP_NOT_INITIALIZED;
+		return 0;
+	}
+
+	if (status != SDW_SLAVE_ATTACHED)
+		return 0;
+
+	guard(mutex)(&priv->scp_init_lock);
+
+	if (priv->scp_init_state == WCD9378_SCP_INITIALIZED)
+		return 0;
+
+	priv->scp_init_state = WCD9378_SCP_INITIALIZING;
+
+	ret = wcd9378_sdca_scp_init(slave);
+	if (ret) {
+		priv->scp_init_state = WCD9378_SCP_FAILED_RETRYABLE;
+		return ret;
+	}
+
+	priv->scp_init_state = WCD9378_SCP_INITIALIZED;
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
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261203-ak-gt-wcd9378-defer-scp-init-fa9cb6a631e6

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

