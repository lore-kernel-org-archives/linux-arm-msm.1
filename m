Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247954;
	b=lx9JvdRYqthqpQFbyj02c+bcT3Ev6XNTIa7JrCy1wRKlE+GeHVGkYoxFMnQ2ZVTslvv6
	 EWG3PNurZkXlkqJ7zHL+lxrf9TSqdHrCXTuQZnNsE7JlgUCHuZaxGQo3+gcitKlZnKsYF
	 JlX3qOZd6jHXkWXSK5zDuw1hz09DAAWl2WXTw2C0OfwgghQbFM+LtJKEdUkrM0+6OKdEM
	 ul2xyrF8oYeuS5KpkQWsFtYjXREtTgIC1XhG0QmiH6w0I9tYYtnTT90ruf/FK9Qw90Av+
	 JfuExImznG3VyuuiiV/HZecTeBChHSxwvBVSyHDSH6KuwAbq5GI2HY7tAvBBy7xGmnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
	b=Cxs+RCEDWUK6Srhcaaoksyx1TqfMFxScFo2bGmyeRMx5p2Yztp1uPYKYlg2OFWTUgSNv
	 TxEpx2/NXm6KXQumcvTtNaZCZC6x1dAMGkVtB2MKclow7Gzk5UdWdwgd5KV7BCHdWvhqZ
	 mOLHYluh6pdJT/D7L897tQe8MqC3YW4d6H7xWRyNBUrRI4TNYPSAgNzHPunBcdW8CGh05
	 k0M8RqiJjY7qu4FhNchXlf9uecpRV6jZWFsT35kttmpeIiaB87e7AyBF7D029nDt+gE60
	 Uiw3cnyuN94gT7p8gkoW54SxGFYo9vULSk1EwPuoqNZVAW9et0x2ZoKEmrIldlUwLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0yCf2vk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFvnIfqL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 781EE606A68B
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 781EE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A0yCf2vk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFvnIfqL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEt61078980
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=; b=A0yCf2vkvG8I7kXe
	LqmytfuLSIOt5lpyHc8M2p7JN/ux1ZbA/7c2QQElqkpuDlqx6+lBDh8YhezeFU4l
	dvIZz+YzlbMQIfOfbsMOEHHoSCgk86Dn9BfEXhdp24gUWFwt2gZ3tN4d1EdhBNLo
	FrFKE4H1St0fCskCFJgwJRZAZGtrHu2+XGKWjlnQyoLgWzBu89ZQlIiLT3kiSR1L
	3fsrBtPXWcQob6cmgA8qTbcN2OM/MUJIfsvIS96/8fbpSGG/TEIZOTNv0GNJDcLE
	AYUifmdjSyRYivD/uLH0Ihya9i5KIlwkYvTUdMup9gTB61nqrVkKZFBQMz8x3FtX
	n/1OtA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr3dx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:32:30 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso2919860a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247949; x=1797852749; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
        b=jFvnIfqLayOAaepvqq5c4gf7Ks/UFMygiR1PvMwdChywXFa32eIr0oROccrbl1yoFg
         e/cg80TmrqhvlT/hawGlWBQ6KHiNmRZtMvCrCqf7tC2E4hiBWV6eSLSQSfAvR18dgy7t
         /aKhN2o32Ao9FKD+eFLYoMVrz7ZMfxMfUews0oXHC7TpCxpgkAphAqxuJb+Pv+clyDqJ
         gg5EE5FLecL+Fox7gSoW3f+5QiPnwXrBo3RLLqdXYv7OPvsctgw6Ni9+MX1sZaEnP2Re
         gpMuujE4O7kIRJONJe3SbUkgW/jh+QVC0cJcn7dhS2hSrdRlt6VeDWfS6VxM/h4vuVa1
         RDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247949; x=1797852749;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iESFkWLgb5J0JHZYanraFaDhkcNW8UUzkpp388z71kk=;
        b=coZAoniptPRhzGznvOBYjUuhjWcnNDmwfXVGnI+bXW4/PFUVbhd1kLQx/hKnULIgHU
         c4hL8iMdEnZs4Yh5m0cCzLCsaq0eieRRH13SSXKWe1hLoPXb4cpAVWKTlOcVxh+3grEH
         JZEVsgy31oTSSZ4u1SjgKgjEtVrxj4Tafb9izfLO5LtFcUVtJan3zr52ZML3LAc8MUn0
         BCn7NzUqtwMua1VwUDeI+Bn2EbNO2boJxi++Q2B2kcwOfuM4kcqH/00BeDXLHaEjEAtF
         0ryeyIoeqjAF7fMEXBG4x7PmOt5EzIGbhFsyQcTcp5jRBngYILx+Ud2mBqAc/AkX+pq/
         XlsQ==
X-Forwarded-Encrypted: i=1; AL+hErEQLSfBdEtvUytyhguDJ/KR98gNdM7UHXl4xNSHBFIvVV9ta/IlnNDynu5UPjljlMRF/FjILiYkpuzzSqpq@vger.kernel.org
X-Gm-Message-State: AB4q+uE/GWdcOH4bBl07DKRvcx17EVt7umQn3AwFAjR67gbQ4ruc/NTp
	HBXU+WBRfwmQ70I+u8AdXyYjA5n62LlQnE93h4aIdFxymy3Dd4ZI59u8OIwYAddypcin0CCEI6P
	82Ja1lmKGUgGj00UzuQ/D3RCoHMUaUPrzNS9zn4rORojZ/ynx+2Xfworrv5oy19tM7Iat
X-Gm-Gg: AZFdTZeyp0ALCMM6grg+qGvUx9kYCDysuAUz9DCbi+n/w9nrDzlYpSI2+SPQQ7rdqZG
	Zlw58S/MSsfH45CLR/r8cYP5zI2L51AhNg7v4O7fEEmJdGJtI5ySOQVUBGDccKRqjFR8POU89kM
	9V6fAz1ZvBMW+bBflJ8iD+hxQpH9CvcqDjd8YruwVVRdA6uoFK7Uf/NOqKmZBHT5XiJW8s0zwdC
	qn71tK9NP0PEWnOW1of500uVKoFD9w84ZfEJjItnUlf/bxcKuHFk82vE6jBF6JHPeQyYF7JRu28
	fBq16gh1cRIdzo80rmRa8CiAnB8xr7QI610hq4ans5HXMLJ6Ojtk4v21OSO24xHcMGaz6/hAxuj
	yPjsjJUXSqFPbmDXWJCtcS2+rXoQ8weCtQ3WJW+tbJ3rAFqXb0Td8zQUTC5sQaDYf6Asjy4Eqee
	n83KPzxUY9sNXg
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr3795715a91.9.1797247949340;
        Mon, 14 Dec 2026 03:32:29 -0800 (PST)
X-Received: by 2002:a17:90b:2d0c:b0:3b7:e593:e076 with SMTP id 98e67ed59e1d1-3b8dd739aa5mr3795695a91.9.1797247948651;
        Mon, 14 Dec 2026 03:32:28 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm5946495a91.4.2026.12.14.03.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:32:28 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:02:10 +0530
Subject: [PATCH 1/4] soundwire: qcom: Reprogram the controller when the
 link fails to resume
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
Message-Id: <20261214-sdw-ssr-recovery-final4-v1-v1-1-79dcb5b3d7dc@oss.qualcomm.com>
References: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
In-Reply-To: <20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX883Uw1n69m6W
 tZaz7FeFucQeU0lZWKHHpYzmjhRNLZYXTztRISQlcqsmh92eLJFuafKw0sgRUOLrdEaQTwoGE29
 Yau0wQScMLyxXt1P9i/j5iKHaYbw7JYo1cryda4u8BoeEaPGfbJtZjxMNx7bDVYSTlVgw9mEDga
 bdWu1MTUIpQPFdKtAvkW1gmqWUyemeZBr5Mg6mb1Sgk4Esid6qmtQcDQcj74RossBaIm4ZuwxJZ
 5sHDLjgkQvMxOnH9VFu9t0jK9rUnQe96PMB9Lx0dhWHBtQFasEXlKjYNSOsBY/SrbUPy3Agf9F4
 nzcYL37Lt0y1eCQJJURqHItFB+mqD1CbH5QNQrqB44f3vo1GZQt9eDC4/O7nHx2VRbyjYCpOT8l
 gMaW1VlN85QqhbmbD0ZmNIoiUF8+/EYH2D6nnx23LRQjLxDfgcR2XcojPPOBWtSAnjWgCekq4Ey
 mhzajJtE6tkHLvvRB0A==
X-Proofpoint-GUID: S2xMFYO486utFv41aluNFvA3xMNcdW89
X-Proofpoint-ORIG-GUID: S2xMFYO486utFv41aluNFvA3xMNcdW89
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fd3ce cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ARwrcR6mEkfRXjcdtagA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfXwtYQapIIfVz7
 +UOYptcELZrAVtYFIbgUOiY0SkF8OlKoPsuCPnCWVRhffbDaHGZcwxF8bTE0FZWYThMeNF1lbZu
 Tn5q3y+jDiioaNbyd4DFf+Gh4uMF7Og=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

A controller whose peripherals can keep their state across a clock stop
takes the light path out of runtime suspend: pulse the audio CGCR, restart
the bus clock, re-arm the interrupts and let the peripherals exit clock
stop.  That path never reprograms the controller, because it assumes the
controller still holds the configuration it was given when the link was
first brought up.

On Qualcomm LPASS that assumption does not survive an audio DSP restart.
The DSP owns the LPASS clock and vote controller, so while it is down the
audio core loses its votes and the SoundWire controller's register block
is reset.  The controller device itself is never unbound - it is a child
of the SoC node, not of the remoteproc - so nothing notices, and the next
resume runs the light path against a controller whose frame shape, ports
and interrupt configuration are all gone.  The frame generator cannot
start, every subsequent command on the link is ignored, and the link stays
dead for the lifetime of the boot:

  7630000.soundwire: swrm_wait_for_frame_gen_enabled: link status not ...
  7630000.soundwire: link failed to connect
  7630000.soundwire: swrm_wait_for_wr_fifo_avail err write overflow
  wcd9378 sdw:3:0:0217:0110:00:3: failed to restore cache: -61

The first pair appears a quarter of a second after the DSP comes back up,
with no userspace involved, and repeats identically on every later resume.

Reprogram the controller when the frame generator fails to start rather
than reporting it and carrying on with a dead link.  The recovery is the
bring-up sequence the clock-stop-incapable path already performs on every
resume, so factor that out into swrm_restart_link() and reuse it: software
reset, qcom_swrm_init(), then wait for the frame generator.

Whether the link has to be enumerated again afterwards depends on how the
peripherals lost it.  They only lose their device number when the bus
clock is taken away without preparing them for it, which is the
clock-stop-incapable case, and there the hardware status is the only
source of truth.  Peripherals that were parked in clock stop kept their
device number and their configuration, so they do not take part in
enumeration again: the status register would report an empty link, and
handing that to the bus core would detach every peripheral it knows about
for the rest of the link's life.  So only enumerate again in the first
case, and leave the attachment state the bus core already holds alone in
the second.

The reset also clears the controller's address page registers, while the
software shadows that let a transfer skip a redundant SCP_ADDRPAGE1/2
write describe state held in the peripherals and survive it.  Enumeration
is the only thing that invalidates them, and a link restored from clock
stop deliberately does not enumerate, so the next transfer would find a
shadow matching the page it wants, skip the write and address whichever
page the peripheral is actually on.  Invalidate them next to the reset
that makes them meaningless, which covers the full bring-up case as well.

This only runs once the hardware has been polled and found not to have
started, so a controller that resumes normally is untouched.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 70 ++++++++++++++++++++++++++++++++++++------------
 1 file changed, 53 insertions(+), 17 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 7935d16b59d6..c3c0057bea41 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2077,6 +2077,47 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/*
+ * Program the controller from scratch and let the peripherals
+ * re-enumerate. Used both for a clock-stop-incapable peripheral's
+ * normal resume and to recover a controller whose registers were
+ * reset while suspended.
+ */
+static void swrm_restart_link(struct qcom_swrm_ctrl *ctrl)
+{
+	reinit_completion(&ctrl->enumeration);
+	ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
+	usleep_range(100, 105);
+
+	/*
+	 * Reset invalidates the cached peripheral
+	 * address-page state.
+	 */
+	memset(ctrl->page1_cache, 0xff, sizeof(ctrl->page1_cache));
+	memset(ctrl->page2_cache, 0xff, sizeof(ctrl->page2_cache));
+
+	qcom_swrm_init(ctrl);
+
+	usleep_range(100, 105);
+	if (!swrm_wait_for_frame_gen_enabled(ctrl))
+		dev_err(ctrl->dev, "link failed to connect\n");
+
+	/*
+	 * Peripherals parked in clock stop keep their device number and
+	 * configuration, so only a clock-stop-incapable peripheral needs to
+	 * re-enumerate here; the bus core's attachment state is still valid
+	 * otherwise.
+	 */
+	if (!ctrl->clock_stop_not_supported)
+		return;
+
+	/* wait for hw enumeration to complete */
+	wait_for_completion_timeout(&ctrl->enumeration,
+				    msecs_to_jiffies(TIMEOUT_MS));
+	qcom_swrm_get_device_status(ctrl);
+	sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+}
+
 static int swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
@@ -2095,21 +2136,7 @@ static int swrm_runtime_resume(struct device *dev)
 	enable_irq(ctrl->irq);
 
 	if (ctrl->clock_stop_not_supported) {
-		reinit_completion(&ctrl->enumeration);
-		ctrl->reg_write(ctrl, SWRM_COMP_SW_RESET, 0x01);
-		usleep_range(100, 105);
-
-		qcom_swrm_init(ctrl);
-
-		usleep_range(100, 105);
-		if (!swrm_wait_for_frame_gen_enabled(ctrl))
-			dev_err(ctrl->dev, "link failed to connect\n");
-
-		/* wait for hw enumeration to complete */
-		wait_for_completion_timeout(&ctrl->enumeration,
-					    msecs_to_jiffies(TIMEOUT_MS));
-		qcom_swrm_get_device_status(ctrl);
-		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		swrm_restart_link(ctrl);
 	} else {
 		reset_control_reset(ctrl->audio_cgcr);
 
@@ -2144,8 +2171,17 @@ static int swrm_runtime_resume(struct device *dev)
 				ctrl->intr_mask);
 
 		usleep_range(100, 105);
-		if (!swrm_wait_for_frame_gen_enabled(ctrl))
-			dev_err(ctrl->dev, "link failed to connect\n");
+		if (!swrm_wait_for_frame_gen_enabled(ctrl)) {
+			/*
+			 * Exiting clock stop assumes the controller still holds its
+			 * configuration. An ADSP restart can reset it, so reprogram the
+			 * controller instead of leaving the link dead.
+			 */
+			dev_err(ctrl->dev,
+				"link failed to connect, reinitialising\n");
+			swrm_restart_link(ctrl);
+			return 0;
+		}
 
 		ret = sdw_bus_exit_clk_stop(&ctrl->bus);
 		if (ret < 0)

-- 
2.34.1

