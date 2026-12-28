Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465903;
	b=rbQjWuQBMtlKnRZQoCwG+nE0AQN9qt7y6a7f9PjHLSvkb5s2QzJM8L6pTSlk6n4AJCvd
	 Gqt8+UslP/4ehZ4uPaiju3kBGLNp8z/nGe38CEOHVR9AjQ0lN3aYYTXrIoFfUSc2GcFu2
	 m8l7YjySoV32LGuR9KBkJD+uPCBF3w0cKL4rWUxhrr28FJi9cKl2hNojxWXM32oo0RRxA
	 TTxrzQrCWiwtMH/tRjRp7+V/xyjSmQ7jb3u1c3cqA7qTbiy1fYmDZc1lgvLL67/OLcUwT
	 5yXcOPg8XYMFQbLPqhjEnWBF+vdx+/6ird61uJJWJiCG0K5ZPhYLnAamL3l+fUaxcSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465903;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
	b=0cer4S/iMiQVUR+zo8kSw3CztNiIwtqssEjMF9z6E/Kjk4zgwTrwV6pkdNUB7qDdsvov
	 pjpHOwxF6Rz+oSmfeutDURC4oC1UDg2Njlomlw6lU8+1xK3wOZ5qkpbQJ/VlSkTna06Y9
	 gPKmmOh4xk3S9lw0CYmizqOC2vmfIiGOs2oIoa7rcx4sL75c1i4+gtRIDUz5S+3diLBhi
	 vvBpo+Bwmj9qzKR7hcumBCeJWQz4HB+Nq0QdiAzWKLl5T9fTQwAA35VpNvRIiwqHm8dk5
	 YlhrEPejlu8Pna/nn0Tdu3hELAOtrgMATcE6AgeFGPQeUHXdt5//Fi17sApiYOhdULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pT2+gojR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RvY0k+OX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F74606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8F74606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pT2+gojR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RvY0k+OX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpXef085264
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9d4+7ke6Uwo
	0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=; b=pT2+gojRCtQsNZpUWzSY1AU4Nth
	JhuZhNjkIp1R0oIc/XRl0B+sdi43J6RqbuyP0e/0y1cn9q+h1Vg8TMW2ZgtxqiWR
	IAi26wn/UOXCp4oUKEbZ9peebME1SjBOUh8mXwYyOBsY1yvjhGOha9UjO8Bbvtlh
	R/pnAadtvl2DjjyH09h5o5r/hZpM4h8aiuQjipdXr/+stMUt2/zYyVsD2vl330zZ
	vZvllPdOw7cgCeAPJW87+BFQX/OeZxb7F5rcoDsoN7FL41k/gdKdQ+kRMagPjSwG
	rolS5KMa3PGWyNj/X+RJrODvGjFeyHuwROKJbTJ6ayOhSd//3j88gaW0wmw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh5dxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:41 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so3584416a12.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465901; x=1799070701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
        b=RvY0k+OXO0V7PJRlJU3r9E38N+zEJyjK1EzSAN3CJyibuL5GB/I8ZBcTjj14O8fiWI
         7WbFsrrVHPd3xysnq/3f1b9F47RM3zKS9xNwKweroOAZpKlF3eAjD6XOWv1J5Np4gVPa
         flN6EKq1XuQRnTR8a8blOjNmCCZEp07MpujOK0ikVd1nIji25mDzOL0hIHFw1OK8da20
         5hBRVE+8jbeMNHUCvJp6cBtKISMOC9CFpU0xbj+SfiuJMnXdxRJHmC4pp/DExmtahxSh
         Xc1cYUqL+h9vSI0pvgWfdxmsaFUZ5nH8cgcM6ka6cA5ea1LYg1QCCERe/UYfzbgUr1W3
         NkBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465901; x=1799070701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9d4+7ke6Uwo0YUuPfD08pXlLScEYgR+c6HFEA9NM7NY=;
        b=WOBLOJXk7kRhwjzwRxCTzKSNllDjhOdPfHQCwpzcw3crrlbViHoFKQt0jUib/epAM3
         PoCmlMcVVe0745pgMLJPeCpItNWvJNxbsQcR1QIXY+30pMFgpwH8sIJPtvR5o0m53WwG
         mOS6pJDod65f68xWo7fVuZ+t/wrfuH9wK1OBM2HvO72F/rycVovQ+WS9p2dUyWwzI2g+
         8qIJyz1pfq0uCgUmFiiffvfkk2VmDcAXfNOYwiHnYrV+v0foZUOwC1o0Uuv3OVrqZQwC
         2V/Uw7s19Yb/sZYlTv/6EF9FPDhitqWBUAR7IWwWAXZQ3DZPHQNqk4HaLKBk3zBJK8kI
         lsdQ==
X-Forwarded-Encrypted: i=1; AL+hErF7fgxB8YEaI7IKpTWpEv8yjGjl7/tYACqN0IroJKYs45IpIK8IfqmXmt1GsV4hP/MPFZCRydFV/SuS759o@vger.kernel.org
X-Gm-Message-State: AB4q+uGvoEtA6osQt4C3YG4cU6c2x0tuGYcBBIisk+ohb8z063M04rWP
	WqlUUdK3ehoz0+X7J8tlRp2bzg0NZM+6FfVDxkFasH62yaX9Cbh+yH6mRqaJgLGEKBa3hnD5Jx3
	ERpShb8oRLsLip624XL8+s/2CnoE0tDoCVGhySTJ4Dvz09F9lMplnaeDiJwkuVYKan2Np
X-Gm-Gg: AZFdTZdo1lAncrxb7wo2ZnRu50ysx5VEedO79q37auHr0ooCy5c+bQZGbJP0u50ejE+
	eKyPgBdjTOWYzpw5qBkG00VYZDnQBpLjPDBZSzB0QiUPhdrIW7WGVx2BosB1aRxmm4tDm/Rz0Em
	SiP/sJh6oVm2GyTT7KKg2VdaBODSiUaYdKi08Q9EzD5jGqWQUZ0u/dB46tOM+cLxAuyap24cYyO
	XB93uv44F0A48Y92dZJ9xRhXfCZLRLRQf/+N0mQoIpIYAZ8o8jyKySzrCcQrlMs+ugBhlnscS8n
	sbrI5ph7CQHjwJMru1oCMETx5ANhAGFvDMeHy1mQlewlAU2RDFUxCb2oh4Zqywwc/PB+l9pr9KI
	th2a/53DGAsQm0Yi6d1rUIA3OuRyMVKfkGWmqzRO16yPWcYbWo5HNhHpf8WlNDPbrPRGJuOEP91
	x9o8m88AWbHXMMeyE=
X-Received: by 2002:a17:90b:578d:b0:3bc:7388:c1e9 with SMTP id 98e67ed59e1d1-3bc7388c3a7mr3963070a91.2.1798465900411;
        Mon, 28 Dec 2026 05:51:40 -0800 (PST)
X-Received: by 2002:a17:90b:578d:b0:3bc:7388:c1e9 with SMTP id 98e67ed59e1d1-3bc7388c3a7mr3963044a91.2.1798465899802;
        Mon, 28 Dec 2026 05:51:39 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:39 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
Subject: [PATCH v7 3/6] usb: dwc3: qcom: Recover controller state after power loss in system suspend
Date: Mon, 28 Dec 2026 19:21:12 +0530
Message-Id: <20261228135115.2721732-4-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX2QJDYlsJThFV
 zOcvK4/dSgR7IoBa0+mwQ6UwjrZyAoQRfFDUZJumgZ9qw6VglHR0xhZFW9aiD2MriXWWntV8f5r
 JtpNEvND3UOFMNunGKgyDvrv52ZEj/znxnreZRKgGYGOf1F/bRBLo68H1zCYC80CfoD2Ii3luNA
 +C7K0728Lm/+uOCitcTfMvKznhRUoU4dUTO3F714dg8Uoen6OZzzp/A6ZK771OTeK2WSylIFf27
 SgAIwi5X7PhttTt2wELVx8Kr5As4IADmjr4b4DUXPnWjxafA8abqbM481Fc/zE6b4kp9eyOuASs
 XTjpo30Wj/JcDbxbof6pZhCgqXFfxjRcrgbrpoPQbMBMhf8RjsoC7IBg6XVPyc7OB2+GmCSBNlm
 Zaj+5aloUTJE7IM8QXUqa5KAD6BKjYlkZgccb2DdWSI+5Vnop+Y61o9L0fFeyY2c3Uklgpq+Qgn
 fGu9s6SIOYgGkoYiuMA==
X-Proofpoint-ORIG-GUID: tH2rGub0gTgVcq6GMal28-IR5iLXihBU
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b32696d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=zc0avqdavqux4FUXZm0A:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX6fOBXb9qsoPa
 MMFT0zNf0ozVQ5BC5e6UIR6LIuLkJL4ZuU4avezV/oERtaSSxo/09avsb6agTbnRkpjuLCykkNe
 Ie1v5NJcG2Jld0X4bGpMDdTPijw6efM=
X-Proofpoint-GUID: tH2rGub0gTgVcq6GMal28-IR5iLXihBU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

On SA8255P, automotive platform requirements call for powering down the
controller's GDSC and entering VDDmin on the APPS side during system
suspend. The controller therefore loses all of its state across system
suspend, regardless of whether wakeup is enabled. Runtime suspend does
not remove power.

Add a per-compatible flag, power_lost_in_suspend, and use it to recover.
The qcom,sa8255p-dwc3 match entry that sets it is added together with
firmware-managed resource support, which the platform also needs:

 - Assert and deassert the controller reset on system resume, so the
   controller starts from a known state. Skip this on runtime resume
   as the controller keeps its state there. The loss is recorded at
   system suspend and cleared only once resume has completed, so a
   system resume that fails is recovered by the next resume of either
   kind.
 - Set needs_full_reinit, so dwc3 core powers the core off and
   reinitializes it on resume. The xHCI host is then reset as well, as
   dwc3 tells xhci-plat that power was lost.
 - In .prepare, resume a runtime-suspended controller first, so the PM
   core does not apply direct_complete to it. The system resume
   callback must always run to reset the controller, and system suspend
   powers the core off, which accesses registers and needs the clocks
   and interconnects that runtime suspend released.
 - Do not arm the wakeup interrupts on a system suspend that loses
   power, as the PHYs are powered off and cannot signal a wakeup.

This follows dwc3-imx, which also sets needs_full_reinit because the
controller loses power across system suspend.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 74 ++++++++++++++++++++++++++++++++++--
 1 file changed, 70 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d17bdb218c97..e310d6c9a3a4 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -70,6 +70,10 @@ struct dwc3_qcom_port {
 	enum usb_device_speed	usb2_speed;
 };
 
+struct dwc3_qcom_priv_data {
+	bool power_lost_in_suspend;
+};
+
 struct dwc3_qcom {
 	struct device		*dev;
 	void __iomem		*qscratch_base;
@@ -89,6 +93,10 @@ struct dwc3_qcom {
 
 	enum usb_role		current_role;
 	bool			has_eusb2_phy;
+
+	bool			power_lost_in_suspend;
+	/* Power was lost in system suspend and the reset is still pending */
+	bool			state_lost;
 };
 
 #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
@@ -380,9 +388,14 @@ static bool dwc3_qcom_wakeup_enabled(struct dwc3_qcom *qcom, pm_message_t msg)
 static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 {
 	bool wakeup = dwc3_qcom_wakeup_enabled(qcom, msg);
+	/* System suspend powers the controller down, runtime suspend does not */
+	bool power_lost = qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg);
 	u32 val;
 	int i, ret;
 
+	if (power_lost)
+		qcom->state_lost = true;
+
 	if (qcom->is_suspended) {
 		/*
 		 * Runtime suspend arms the wakeup interrupts in host mode
@@ -397,9 +410,11 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 	/*
 	 * Only a host with wakeup enabled keeps the HS PHY powered and parks
 	 * it in L2 across suspend. A peripheral disconnects from the bus and
-	 * powers the PHY off first, so its link never enters L2.
+	 * powers the PHY off first, so its link never enters L2. The same
+	 * holds for a system suspend that loses power, as the core fully
+	 * reinitializes on resume.
 	 */
-	if (dwc3_qcom_is_host(qcom) && wakeup) {
+	if (dwc3_qcom_is_host(qcom) && wakeup && !power_lost) {
 		for (i = 0; i < qcom->num_ports; i++) {
 			val = readl(qcom->qscratch_base + pwr_evnt_irq_stat_reg[i]);
 			if (!(val & PWR_EVNT_LPM_IN_L2_MASK))
@@ -415,9 +430,10 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 
 	/*
 	 * The role is stable during suspend as role switching is done from a
-	 * freezable workqueue.
+	 * freezable workqueue. A system suspend that loses power cannot wake
+	 * the system through the powered-off PHYs, so don't arm the interrupts.
 	 */
-	if (dwc3_qcom_is_host(qcom) && wakeup) {
+	if (dwc3_qcom_is_host(qcom) && wakeup && !power_lost) {
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
@@ -445,6 +461,28 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
+	/*
+	 * Only system suspend loses power; runtime suspend keeps it, so there
+	 * is no state to recover on runtime resume. Go by the recorded loss
+	 * rather than the message, so a failed system resume is recovered by
+	 * the next resume, whichever kind it is.
+	 */
+	if (qcom->state_lost) {
+		ret = reset_control_assert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
+			return ret;
+		}
+
+		usleep_range(10, 1000);
+
+		ret = reset_control_deassert(qcom->resets);
+		if (ret) {
+			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
+			return ret;
+		}
+	}
+
 	ret = clk_bulk_prepare_enable(qcom->num_clocks, qcom->clks);
 	if (ret < 0)
 		return ret;
@@ -460,6 +498,7 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	qcom->state_lost = false;
 	qcom->is_suspended = false;
 
 	return 0;
@@ -706,7 +745,11 @@ static struct dwc3_glue_ops dwc3_qcom_glue_ops = {
 static void dwc3_qcom_fixup_properties(struct dwc3 *dwc,
 				       struct dwc3_properties *props)
 {
+	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+
 	props->skip_phy_init = true;
+	/* Controller loses power on system suspend, even with wakeup enabled */
+	props->needs_full_reinit = qcom->power_lost_in_suspend;
 }
 
 static int dwc3_qcom_probe(struct platform_device *pdev)
@@ -716,6 +759,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 	struct dwc3_qcom	*qcom;
 	struct resource		res;
 	struct resource		*r;
+	const struct dwc3_qcom_priv_data *priv_data;
 	int			ret;
 	bool			ignore_pipe_clk;
 	bool			wakeup_source;
@@ -727,6 +771,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 
 	qcom->dev = &pdev->dev;
 
+	priv_data = of_device_get_match_data(dev);
+	if (priv_data)
+		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
+
 	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
 	if (IS_ERR(qcom->resets)) {
 		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
@@ -907,6 +955,24 @@ static void dwc3_qcom_complete(struct device *dev)
 static int dwc3_qcom_prepare(struct device *dev)
 {
 	struct dwc3 *dwc = dev_get_drvdata(dev);
+	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
+
+	/*
+	 * Resume must always run to reset the controller, so don't let the
+	 * PM core skip it for a runtime-suspended device (direct_complete).
+	 *
+	 * Suspend then powers the core off, which accesses registers, so
+	 * bring a runtime-suspended controller back first. The PM core holds
+	 * a runtime PM reference until complete(), so it stays active and
+	 * dwc3_pm_prepare() cannot request direct_complete, but it still
+	 * applies the wakeup setup that complete() undoes.
+	 */
+	if (qcom->power_lost_in_suspend) {
+		int ret = pm_runtime_resume(dev);
+
+		if (ret < 0)
+			return ret;
+	}
 
 	return dwc3_pm_prepare(dwc);
 }
-- 
2.34.1

