Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539339;
	b=2AETVZyX8IzBfzT3ZxWqM6DJWM6d/nZO0m6esiuZfS7iuUDQ8phILLTPmmRt/ncacDPr
	 7aqn7PN3m0UQjPSJSVTi+0PxorH29OZqx+LHnMNb3KP45gyOspdVKhX4YfH56fN1VYqRG
	 t6g8MqitxiSV8p4SM2S7u3yZdwnKamxIHnLKP6D7KISg2TP/OLrwrCPCDSaWDwQflntCa
	 jkD8oU0kYIkKc9PNfexkKAh4Rz++ZPZUdDnZmA+oL758x6JygOBl/ISTEttGP6zj/GSCm
	 0MQm/rOiEN9oG/5FMWpUcsq2mgRUyy8IQyVaoE/icPJ2I2fR66Gj5ZTFIlYGmr3NrIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
	b=GBpGnGgKXHayCsjyv6L46lDvw6EVoaSYiNawIHejJPSxpJIJn6MSZn2/pqR3r2U3IOEX
	 0pKjnhoPthNSLjiLB7Bw+rCLwXPH1lkwTohtKFNYwqJsbLGzJv2M4ermDayQYP3VY9xYU
	 S8UYTJhphRWJkjo/O0xB3zZORdKcauQfzvCHvY4xwxPhq4UmLL6wgpj9MjgFBQSunUr0R
	 GIsVYN3T8fsjHNMpDsj8ez1JiHyihX5EaTxLhKFkNLrRIKewecmNGa65qTZyDY5+paUSq
	 f9nFSU0dObHsW78zKIfUIH1kLSSgUAEcyQghN/Eme67fQBiWCZV1lSWBcC8bLIrVQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163FD606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OSNCkChK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC1iazJ+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQmX3492369
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=; b=OSNCkChKMc6F/SeU
	1SPV+hcA6OzoHfMWAQta2sk+mWznoxcPicvS/zrBVm7bOEmfemQVQi4sdHJKID8S
	E2QOmaPQyJgwIgE0VKW4HupZhbdr013xkLs0TgWXyaCZquCukYtjR/4y1f/FeZpF
	TwIUZEvxDIZPkTceodmUy3egVSKiXRztSqQuP/s2tiqUddne8LOzWMO2nHaJoY6z
	2gAdxX1ruv+A2tqEJ58JniODc6fwoXn2QY2Rqy62UOj5JBk0Hp9m/DM0DaCN71i1
	H4YZ8gujiI86avHxjbnb5fdoxCmkzGiBYpy6JFJetfh0+g1jYn0tZQcF8K4CdjxL
	CRhSag==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justray2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:38 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f716ab12f6so76136765ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539337; x=1799144137; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=HC1iazJ+lN2BrcDXsKHLvhvqMp0yPKByHOHb3rLYEyFh4mngj6Yy8jruGam9CR3GzS
         YyWzwC75kzoTbn4oQxW7gRAc1dAUJZKUENVhCYxtpfIfQqTR6nDRZtWoS4v5tF33eG54
         Vq+7zN9pzIwRW+yvDoadL5x2S+pNUBbToKckAauG2N4wem2pYWp3y0Kh6xpyHsoNgNzk
         0U6tFJWZRk+eATO6sL+yyETmFYzq7QMLVvmN/BFJ5APt14A8gSBX3o298B9Vr6W4Vn/W
         aMkNMe528AbPOQTuvhJ0oFSoGqBL/QFxKsfSOGXYAnJz8vMMzXxD3v0Ae4iYYcyqku0N
         fESg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539337; x=1799144137;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+5twaIpNynewBFmBZlSvJnZn7VN/4PxoGv881QdMeU=;
        b=QaC0w9yWV9e3pEOyWMGGWpoK4UaPVbcqmCo5cqVM9jzg9BEaj++zDQNI2GNx59GlPR
         bhZ6TR6BVhqnGj66pEgcrfBCB/qic/YAY5UNgSJnL1oZpzLH2gx2gzpuubriC7eAJALv
         70iEcznp2daHBs5atry8SNsKN14UdPoXq4b9/MNvTlRN56bs6ZrwnUKbdBbT8bcN/JiZ
         GTYuzjIdSxetPzFJd5/HPBVyhmC4pLK4N3qyt5s1caB/RJe4x/sNjHlWEHxNkJk1W6N9
         B1DLyIOy8bcKDnCsM0q1UoglNxi+iuy+dczrhA+HDwRedfzPi3Fs0ph7aToDPwxW0ldn
         JI1A==
X-Gm-Message-State: AB4q+uHPsLEtRU5UHIDdMyiwl1JHBMewgPSd75DPuCAHOoStprYnxX9/
	2tMq6qwOgyFFwIJ7oD8J9diBFhvSA+oL9jd/N40I0BgNpA7ERw2LChz8TCCiB9mJb1zdRA2GfQw
	bQz2i/fhjvppZauVaevAck+1bbv9zOEjIGK7//ksrqJnx5SY/X/oy73wESO98rk4XKd4=
X-Gm-Gg: AZFdTZfMcNe8s97s1G29uzGNcySS2jMQtSd/YAKmUVwYmA2l0r4vWB1mN2JDTWG2qrV
	Z1iBKybcfcafZO3kDAKhyHX2OTC62WR9lhkmSfsdj6A+WVmCLo5yXom3frCCQh50rfuCr81zEiK
	oH45UK8VWA6W2k7JLPo3bbzUPXz6qhOjBqJzkexXmFeuQlsjU0NCEbQqab6rbruLeymwMRdpS81
	nbpEzEJMD1XYSUA0QXHly2ISmVQfzDsw2Lx/DE16OFXuBzTNKFHzJF3AN8AyVkCLNWMmoDJoplY
	cW9jwsdbmzyu63+DrGERZ27qc+fOra6LTi7UemNzp0+augonFh/ASfk8cT4fuzDtOqRuwVbgWob
	Boo8mkv02wd6DfRNefNeJEGMgZ/HURae8kL8VKm6001JtdGBIHo1Aa7ztGSYApNMxVbLgBzQyJc
	RCKm07Cx2F8atrZA==
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229755ad.58.1798539337243;
        Tue, 29 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a17:902:ce92:b0:2f5:a03b:1c2b with SMTP id d9443c01a7336-2f772161d59mr208229535ad.58.1798539336736;
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:36 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 15:45:21 +0530
Subject: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system
 from USB events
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
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=4939;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=G54XKt3mnhIU2d/I0ppLX0LbDR6z0hvBz7r1KCMlPYs=;
 b=uIQ/ihX2luqP/dfPyRwCvQZq2mb/av5X2jefJRwhmag5KCZr8HxH4znVP2okqDfboveil2GeA
 INdFUKq0kXCBGqiI4qYstQrq7ynSqtkp9Te3m1aVGBpihcDRZUoMCBZ
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfXzRcES/5FTZK8
 txSAwPWZ93erD3JT9KtKDcxLzy2al/PTsmF/Am7dGOk73ZmznyJ5d4hyKUoDceNL8IXkexe908r
 c2LrajpaLklto787/a6V47CJISoo9YI=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b33884a cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Wkl-ysU38rP3iHd-tyYA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: KfBPMZ2nNdia3vusAv_T0yRYVTubN4b5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX3TQm0hbLmy7T
 UytbjG2vhEz4M7FZLJtcwyDj2phA7hA9j3HNDQIHWS3XvxSWgDGQsJWjHrcGCAV5YwGgIY/hJXI
 scfpa/fivj/qqNeMwHj5vwaAHWC6ckhWdgEFaiA2EqdiX4vfCP4wdpIar39UFqs8H3I8HdgAuBm
 HPKuLqMjduTUcHtByX81tckbGFmyueAepV79v+Y0GNufZK53//oVJDQxgtJ+Iv7nBryT2EqAeCn
 CH5itu6klUL0fh9cFodSMrTIvGzxJpaVr9P7SPxrYMTdNoiGn/tCgWMNj0WfKaAHmjEzjhdhApp
 7qe5vCqddWqRmRKMYLbngD+oji/wXmXfYCEnnC51Fw7+HIsdw2DsOWdNGMg12aPoRiOymHJ8IQy
 PNAbxI4JIth4lo1jQxhWXK1k6YcLzEKNnMoO/Fc9YXQI0A/t3jf53Y5Hsr1Qf+yAyjEv01CVVl6
 rYo7y3OrP0I7xGWLxSQ==
X-Proofpoint-GUID: KfBPMZ2nNdia3vusAv_T0yRYVTubN4b5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290040

The Type-C port IRQs (VBUS change, CC state change, attach/detach,
etc.) are requested without ever being marked as wakeup sources, so
connecting or disconnecting a USB cable cannot wake the system from
s2idle suspend.

Add support for marking the Type-C port as a wakeup source based on
the new "wakeup-source" DT property, so VBUS and cable attach/detach
events can wake the system from suspend.

Acked-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 4 files changed, 55 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..a3bbf596136f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -124,6 +124,23 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_suspend(tcpm);
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	return tcpm->port_resume(tcpm);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(qcom_pmic_typec_pm_ops,
+				qcom_pmic_typec_suspend, qcom_pmic_typec_resume);
+
 static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
@@ -154,6 +171,7 @@ MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 		.of_match_table = qcom_pmic_typec_table,
 	},
 	.probe = qcom_pmic_typec_probe,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820c9187..f4245a18be07 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	int (*port_suspend)(struct pmic_typec *tcpm);
+	int (*port_resume)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3e7e56..599ad1a945ba 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -701,6 +701,34 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		enable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	int i;
+
+	if (!device_may_wakeup(pmic_typec_port->dev))
+		return 0;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
+		disable_irq_wake(pmic_typec_port->irq_data[i].irq);
+
+	return 0;
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -781,6 +809,10 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
+
+	device_init_wakeup(dev, of_property_read_bool(dev->of_node, "wakeup-source"));
 
 	return 0;
 }
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
index 2ca83a46cf3b..3bcceae3b674 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h
@@ -32,4 +32,7 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct regmap *regmap,
 			       u32 base);
 
+int qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm);
+int qcom_pmic_typec_port_resume(struct pmic_typec *tcpm);
+
 #endif /* __QCOM_PMIC_TYPE_C_PORT_H__ */

-- 
2.34.1

