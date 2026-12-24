Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118802;
	b=gqr5/I2nHpEobYvYvHmrNPoQpOXlLDRQXT/p9sTTuHONI+71VqKo8uCzGmOVfIZ7RZYt
	 OQVvpE8OdBnWffzB5uwTBD+BjwnQIkQMi1zYCWSBNjWR6vUATYDoInky1uBaUKLggq84w
	 yuGOsbz8yhEuKuLdbFAv+zNPHEpJZ7K2Zu3yc/pATKozuLu4gliVIjUlAnd4GgmcFQzzg
	 WsYgOL5NW07E711yZUAGFAfamzZcaPt5Ey6z7jZ+aYK4kCBwFVBCXFV3fz9J2Z2cDod2C
	 eDe4Gdcbdj8Nldfm2ujnzwz/TBS8BBR+sH3hz7w9co6sVSPKiM4bgPg+lv1itWtKeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
	b=fsK+d4DIIwA4S42FeeH+umUiuM5iZgpj1XP+B8hFFVEJyoTkBSyYmTsGclvmeYFQ29x/
	 3qpkTIDcKTdvIPSDFMWU+6rCIihZAklTvHclOeW7pyabsgQYoG363LBlc7HuXxPN1fe34
	 XdXGluySxrQZDksQKePeiX9KqR2Xtpc0D7UugEcXkrIBODQ08ZU5jLsC1IN8vpq6RzfyN
	 +pt/We2k86yk2uM1K4Ywl6PlGdPUBDwZuntit1QqEaMGLWb7GYexHvE4HjqFI0s+S9K8u
	 eaNDzddxBQmc1brlsMQuwjf/UeJ4rr+EPrDu207lDGifX3wb1dQu2axe6sZ/283oBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INoVPias;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ovm9XTLK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9081606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9081606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INoVPias;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ovm9XTLK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Nmi182041
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=; b=INoVPiasgtrV6edD
	eLJgXhPW6vgKKWgjSFIq8le3Q7Q8qU/WsRn+HLaWEchySOSf7TmCt1PjiMyiZDp4
	/tM8FIaUwcuTBJtFpcxR+SEve9KKiYf6P4EoGdrJ5NMT4SomS1EMmy16gPQI8+PN
	kpJOcE/g3jaKzO8kCI555qnXJR5AvxrFLHXiejJ74qyz4RP/SJJSkdoAilZxKbBe
	9ilAG8ahQFkpdKfooUlP6ynoffBL5ZD6rKT/Cg+3zNA40t3wqFeYl1j3YnxPvwpw
	sm2xZIzRiOcGSq+7s+mqzzGqxP7oa4TnPdru7SCOLI+AygrzFBcr/YnKgS74TdDq
	ROIYfg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0vhxk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 13:26:40 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba327a527so3868823a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798118800; x=1798723600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
        b=Ovm9XTLK/uZMVFxyQHrbwi5ZY9TUZPmSfkbLdFWBex/zDOg3LoyBe9cYy8lUO0gel8
         QS3sA1zpBJUrH/nIamdiu/4YTP+tJdu+tFMiQrq7WZNbh/B9c1w8oR4d59d5Jjl/aMD8
         oK1dMeSs3cGSL5Xd+YiQBkXlBwt1W/UOO82RxSP9PigP5x+yekQpWUCxMqwsM4RQaH81
         ckdGFFfIgnEnBiKpYsC7Pcv3WfZn54cJmd5Hir5nA8EggGEFf2vj/+IpUnZ5ic8/SlVJ
         j81E6BLmJz4yCNZo7qgZPprUaXfxru5d4kT031OxuTFFphgDgFKw51rEM3/9olY1XQzX
         xftA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118800; x=1798723600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NgKnPuYxjz9n+skZaj4pQbxLhujGvZaEsJYjWYO58I=;
        b=BzUqZFEHcpiw1DPx1eBhq8rhy/LE0zEZex692rzmovNbAPh9Lav5oUu1uMqEG7AoJN
         +DT3t+hN61acoDzagebi1qug3cF3r34xAr6wmayKMVr8qRMLSHCefPqSPFn8qi1WLkiM
         YhrGXjJQ5cfWoQrv8tdCqTTyZUn1SIydT8AuxjkdLe8QrFxdmOdASAUH90DwOKQIZcrV
         3Im+LQehxHfR4HGD3q4id3aXu0I6crMoLyZOxKxfiBus/I34h6rWl/TFVW1VRBU4mz0k
         8r7jf0+sUJU8nIR6tKIt8DdvaL8HJ+CtxsboPqEoAWVux7Y6cbWR1tGP8l1TPifyloNa
         tA4Q==
X-Gm-Message-State: AB4q+uFTM+tPMfdTic+rBh1/hnWa7dqy09s3B9QTMvqwzLUINqmmtFRI
	AIJdjhj/fj6Z4IpwyggN763A4aVPPnVaum1w6/z3ckl0ellspkVGDcx1pIZUIjpjrfnKePX8PWZ
	jbZLNnkOULq4hspitWLX4r5vqavKFinmEsGx4yCpkBFCSd+9unCPshGtY3zvp+bRQYMnj
X-Gm-Gg: AZFdTZcLFtGuMKzgKL7N4poVQBEm6NTbRc4+5Vc4wyklaiFIo7ozATFZzOqbndv6tmx
	FwASuc6SQGoUjB5/pijuU3iMdLqqHREPnuG9lWWNOUAhyp3xlWu9KPbrj5B3qJ988+vrVJ2TlQz
	ZknjowXgbJYlQNlNUivp9G4AgrqRCj6/1algiehtINbu5q3tF8mIhYHTzLW5QQ05LT9eUXsmbQm
	SPepwjwlWUdRsel2ZT7Z3A4RAIwsYl2lUwIgjgalr4OwZOb59m1wcyxpOw22Tn6rFPtXysDyIwT
	MygRkkR4mE2G3KVM6MexfZ6hsboyCxj2BOTD+l/jNTtw0QL0U7iHI8mkl5C5fQLNegtivYeX8lz
	/KS9F28UpueiLBaGe62khGipeuqOBCaP8giwRMI3OyyIKPBMvnIuo7E1fjDYYYK8U57WCJoUxIV
	SKnluYaTRFmcb+3BjOZA8N+82QYWpTcWu6tFIB52XFRIBtH6Og4obeND2joNWjkzIo6X6NCmghT
	hcNNPbTWQ==
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr7930887a91.37.1798118800078;
        Thu, 24 Dec 2026 05:26:40 -0800 (PST)
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr7930851a91.37.1798118799520;
        Thu, 24 Dec 2026 05:26:39 -0800 (PST)
Received: from hu-sivagupt-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4215073a91.9.2026.12.24.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:26:39 -0800 (PST)
From: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:55:53 +0530
Subject: [PATCH RFC 3/4] mailbox: qcom-cpucp: support multiple regions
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
Message-Id: <20261224-mbox-v1-3-23822f62502a@oss.qualcomm.com>
References: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
In-Reply-To: <20261224-mbox-v1-0-23822f62502a@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-rt-devel@lists.linux.dev,
        Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798118778; l=12961;
 i=sivansh.gupta@oss.qualcomm.com; s=20261009; h=from:subject:message-id;
 bh=uIEO1ehPD5I6YiWDcnyk1zmL+HGC9KOPCd6rojL5Ptg=;
 b=hdCpRP0z11LcQlap6Ufe4Iw9HLIStDGiJB8ahRQl426ltqHg04NScxp42bYGCJ0szjTMpPNOc
 xyEM/ghONenAcvmcGfK+HOQoDLglUzChUj4O+0X/iZVFWCR07we7E55
X-Developer-Key: i=sivansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=FlECOaX69DTzzKU8Gkt1zsAy0qNbAjbWuX+HULfCv/Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX6d6HBFopVBS2
 wFRn6Qi3ct/sUAQRzhwgn6ejzPfepwv7djSvH3Bf8ngU7u5kIrdVhXFs32HjNZyq+GqK6Edqcwy
 fI9xz1eCk7a+fPy+j0Feteui2OPDC8LIvh2r8WS0op7OSLiNWdb4gFvrFQLVR/y4cuY9XYwUYxT
 SLW/nQsbHYvPyOiC7txz1g01pmmetonvl5xBdnJ7zd3uMmVBsKZf+LcwigAOgFGSmSxGrQ7J2t6
 SsWUaOC8ym2K2fXV5P+pQf0JsgCD4iQzpYOjAyb2oz+R1BwBQ0OOsU7f7UvAv3NHGP4F4Q/s/+u
 98+c5CWpVHFSHGZR0XGKrphNoP8xiMb4zOnRA0NrutPVbHsBpkJXuYQqfwGwsbgdSrqKonDerRL
 rSAzMGSyX5BxJpPhknjGjgDQogpelSkGX5nK8FjBpkpVR2VStuK1hhdS4m/6AJHTkgAQL5wZtFj
 G7h96gkMzBuHKYVB5Lw==
X-Proofpoint-ORIG-GUID: V4KPGA5Ye3TjQbbsbm20vDwSnk96TtbK
X-Proofpoint-GUID: V4KPGA5Ye3TjQbbsbm20vDwSnk96TtbK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MyBTYWx0ZWRfX4uDJflGvoXTw
 4+j2OmkbgoYKK7jk3RRBwCeCrQE6p8zoAVP7GfjTZW6WWTbET4Shtrdy0L6YEuNvlPV+Vu7U1V5
 mQWHeIPAjTwD/bNtvlXgTld2TJIKJVE=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2d1d90 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=F1mQwStx83Mkul4kBLcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240053

Add support for shared RX region and multiple TX regions.

Mailbox clients now encode the desired channel and region within the
passed cell value, the lower 8 bits describe the desired channel and
the rest describe the desired region.

The new driver also adds reference counting for channels in use, disables
them when no clients are using the channel.

Signed-off-by: Sivansh Gupta <sivansh.gupta@oss.qualcomm.com>
---
 drivers/mailbox/qcom-cpucp-mbox.c | 277 +++++++++++++++++++++++++++-----------
 1 file changed, 197 insertions(+), 80 deletions(-)

diff --git a/drivers/mailbox/qcom-cpucp-mbox.c b/drivers/mailbox/qcom-cpucp-mbox.c
index b88ea2527265..1122ae4b5f29 100644
--- a/drivers/mailbox/qcom-cpucp-mbox.c
+++ b/drivers/mailbox/qcom-cpucp-mbox.c
@@ -12,6 +12,8 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <dt-bindings/mailbox/qcom-cpucp.h>
+
 #define APSS_CPUCP_MBOX_CMD_OFF			0x4
 
 /* Tx Registers */
@@ -25,6 +27,8 @@
 #define APSS_CPUCP_RX_MBOX_EN			0x4c00
 #define APSS_CPUCP_RX_MBOX_CMD_MASK		GENMASK_ULL(63, 0)
 
+#define MAX_SUPPORTED_CHANNELS 64
+
 /**
  * struct qcom_cpucp_mbox_data - Per-hardware mailbox configuration data
  * @num_chans:			Number of IPC channels supported by this hardware
@@ -33,90 +37,122 @@ struct qcom_cpucp_mbox_data {
 	int num_chans;
 };
 
+struct qcom_cpucp_mbox;
+
 /**
- * struct qcom_cpucp_mbox - Holder for the mailbox driver
- * @chans:			The mailbox channel
- * @mbox:			The mailbox controller
- * @tx_base:			Base address of the CPUCP tx registers
- * @rx_base:			Base address of the CPUCP rx registers
+ * struct qcom_cpucp_mbox_controller - Per controller data
+ * @parent: Parent mailbox driver
+ * @chans: Mailbox channels
+ * @mbox: Mailbox controller
+ * @chan_mask: Mask of active channels
+ * @tx_base: CPUCP TX register base
+ * @rx_base: Shared CPUCP RX register base
  */
-struct qcom_cpucp_mbox {
+struct qcom_cpucp_mbox_controller {
+	struct qcom_cpucp_mbox *parent;
 	struct mbox_chan *chans;
 	struct mbox_controller mbox;
+	u64 chan_mask;
 	void __iomem *tx_base;
 	void __iomem *rx_base;
 };
 
-static inline int channel_number(struct mbox_chan *chan)
-{
-	return chan - chan->mbox->chans;
-}
+/**
+ * struct qcom_cpucp_mbox - Main mailbox driver
+ * @num_controllers: Number of TX-region controllers
+ * @controllers: Per-TX-region controller data
+ * @chan_users: Users of each shared RX channel
+ * @rx_base: Shared CPUCP RX register base
+ * @lock: Protects shared RX channel state
+ */
+struct qcom_cpucp_mbox {
+	u64 num_controllers;
+	struct qcom_cpucp_mbox_controller *controllers;
+	u64 chan_users[MAX_SUPPORTED_CHANNELS];
+	void __iomem *rx_base;
+	// lock for shared RX
+	spinlock_t lock;
+};
 
 static irqreturn_t qcom_cpucp_mbox_irq_fn(int irq, void *data)
 {
 	struct qcom_cpucp_mbox *cpucp = data;
 	u64 status;
-	int i;
+	u64 val;
+	int i, j;
+	bool is_owning = false, is_handled = false, is_channel_handled = false;
+	struct qcom_cpucp_mbox_controller *controller;
+	struct mbox_chan *chan;
 
 	status = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_STAT);
 
-	for_each_set_bit(i, (unsigned long *)&status, cpucp->mbox.num_chans) {
-		u64 val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
-		struct mbox_chan *chan = &cpucp->chans[i];
-		struct mbox_client *cl;
-		unsigned long flags;
-
-		/*
-		 * Provide mutual exclusion with changes to chan->cl.
-		 * Save cl locally and clear the HW interrupt inside the lock,
-		 * then invoke mbox_chan_received_data() outside the lock to
-		 * avoid a PREEMPT_RT self-deadlock: mbox_chan_received_data()
-		 * can call back into mbox_send_message() via scmi_rx_callback()
-		 * -> mailbox_clear_channel(), which re-acquires chan->lock
-		 * (converted to an rt_spinlock under PREEMPT_RT).
-		 */
-		spin_lock_irqsave(&chan->lock, flags);
-		cl = chan->cl;
-		writeq(BIT(i), cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
-		spin_unlock_irqrestore(&chan->lock, flags);
-
-		if (cl)
-			mbox_chan_received_data(chan, &val);
+	for_each_set_bit(i, (unsigned long *)&status, MAX_SUPPORTED_CHANNELS) {
+		is_channel_handled = false;
+		for (j = 0; j < cpucp->num_controllers; j++) {
+			unsigned long flags;
+			struct mbox_client *cl;
+
+			controller = &cpucp->controllers[j];
+			spin_lock_irqsave(&cpucp->lock, flags);
+			is_owning = controller->chan_mask & BIT_ULL(i);
+			spin_unlock_irqrestore(&cpucp->lock, flags);
+			if (!is_owning)
+				continue;
+
+			if (!is_channel_handled) {
+				val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_CMD(i));
+				writeq(BIT_ULL(i),
+				       cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
+				is_channel_handled = true;
+				is_handled = true;
+			}
+
+			chan = &controller->chans[i];
+
+			spin_lock_irqsave(&chan->lock, flags);
+			cl = chan->cl;
+			spin_unlock_irqrestore(&chan->lock, flags);
+
+			if (cl)
+				mbox_chan_received_data(chan, &val);
+		}
 	}
-
-	return IRQ_HANDLED;
+	return is_handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
-static int qcom_cpucp_mbox_startup(struct mbox_chan *chan)
+static inline int channel_number(struct mbox_chan *chan)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u64 val;
-
-	val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-	val |= BIT(chan_id);
-	writeq(val, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-
-	return 0;
+	return chan - chan->mbox->chans;
 }
 
-static void qcom_cpucp_mbox_shutdown(struct mbox_chan *chan)
+static int qcom_cpucp_mbox_startup(struct mbox_chan *chan)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u64 val;
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 val, chan_num;
+	unsigned long flags;
+
+	chan_num = channel_number(chan);
+	spin_lock_irqsave(&controller->parent->lock, flags);
+	val = readq(controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	val |= BIT_ULL(chan_num);
+	writeq(val, controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	controller->parent->chan_users[chan_num]++;
+	controller->chan_mask |= BIT_ULL(chan_num);
+	spin_unlock_irqrestore(&controller->parent->lock, flags);
 
-	val = readq(cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
-	val &= ~BIT(chan_id);
-	writeq(val, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	return 0;
 }
 
 static int qcom_cpucp_mbox_send_data(struct mbox_chan *chan, void *data)
 {
-	struct qcom_cpucp_mbox *cpucp = container_of(chan->mbox, struct qcom_cpucp_mbox, mbox);
-	unsigned long chan_id = channel_number(chan);
-	u32 *val = data;
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 chan_num;
+	u32 *val;
 
+	chan_num = channel_number(chan);
+	val = data;
 	/*
 	 * mailbox_clear_channel() calls mbox_send_message() with NULL data to
 	 * signal the remote side that the channel has been cleared.  Nothing
@@ -125,11 +161,58 @@ static int qcom_cpucp_mbox_send_data(struct mbox_chan *chan, void *data)
 	if (!val)
 		return 0;
 
-	writel(*val, cpucp->tx_base + APSS_CPUCP_TX_MBOX_CMD(chan_id) + APSS_CPUCP_MBOX_CMD_OFF);
+	writel(*val,
+	       controller->tx_base + APSS_CPUCP_TX_MBOX_CMD(chan_num) +
+	       APSS_CPUCP_MBOX_CMD_OFF);
 
 	return 0;
 }
 
+static void qcom_cpucp_mbox_shutdown(struct mbox_chan *chan)
+{
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(chan->mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u64 val, chan_num;
+	unsigned long flags;
+
+	chan_num = channel_number(chan);
+	spin_lock_irqsave(&controller->parent->lock, flags);
+	val = readq(controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	if (WARN_ON_ONCE(!controller->parent->chan_users[chan_num])) {
+		spin_unlock_irqrestore(&controller->parent->lock, flags);
+		return;
+	}
+	controller->parent->chan_users[chan_num]--;
+	controller->chan_mask &= ~BIT_ULL(chan_num);
+	if (val & BIT_ULL(chan_num) &&
+	    controller->parent->chan_users[chan_num] == 0) {
+		val &= ~BIT_ULL(chan_num);
+		writeq(val, controller->rx_base + APSS_CPUCP_RX_MBOX_EN);
+	}
+	spin_unlock_irqrestore(&controller->parent->lock, flags);
+}
+
+static struct mbox_chan *
+qcom_cpucp_mbox_of_xlate(struct mbox_controller *mbox,
+			 const struct of_phandle_args *sp)
+{
+	struct qcom_cpucp_mbox_controller *controller =
+		container_of(mbox, struct qcom_cpucp_mbox_controller, mbox);
+	u32 region_num, chan_num;
+
+	if (sp->args_count != 1)
+		return ERR_PTR(-EINVAL);
+
+	region_num = sp->args[0] >> QCOM_CPUCP_MBOX_REGION_SHIFT;
+	chan_num = sp->args[0] & QCOM_CPUCP_MBOX_CHAN_MASK;
+	if (region_num >= controller->parent->num_controllers ||
+	    region_num != controller - controller->parent->controllers ||
+	    chan_num >= mbox->num_chans)
+		return ERR_PTR(-EINVAL);
+
+	return &controller->chans[chan_num];
+}
+
 static const struct mbox_chan_ops qcom_cpucp_mbox_chan_ops = {
 	.startup = qcom_cpucp_mbox_startup,
 	.send_data = qcom_cpucp_mbox_send_data,
@@ -141,7 +224,8 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 	const struct qcom_cpucp_mbox_data *data;
 	struct device *dev = &pdev->dev;
 	struct qcom_cpucp_mbox *cpucp;
-	struct mbox_controller *mbox;
+	struct resource *res;
+	struct qcom_cpucp_mbox_controller *controller;
 	int irq, ret;
 
 	data = of_device_get_match_data(dev);
@@ -151,18 +235,37 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 	cpucp = devm_kzalloc(dev, sizeof(*cpucp), GFP_KERNEL);
 	if (!cpucp)
 		return -ENOMEM;
+	spin_lock_init(&cpucp->lock);
 
-	cpucp->chans = devm_kcalloc(dev, data->num_chans, sizeof(*cpucp->chans), GFP_KERNEL);
-	if (!cpucp->chans)
-		return -ENOMEM;
+	if (pdev->num_resources < 2)
+		return dev_err_probe(dev, -EINVAL,
+				     "need at least 2 regs, %u given",
+				     pdev->num_resources);
 
-	cpucp->rx_base = devm_of_iomap(dev, dev->of_node, 0, NULL);
-	if (IS_ERR(cpucp->rx_base))
-		return PTR_ERR(cpucp->rx_base);
+	cpucp->num_controllers = pdev->num_resources - 1;
 
-	cpucp->tx_base = devm_of_iomap(dev, dev->of_node, 1, NULL);
-	if (IS_ERR(cpucp->tx_base))
-		return PTR_ERR(cpucp->tx_base);
+	cpucp->controllers =
+		devm_kcalloc(dev, cpucp->num_controllers,
+			     sizeof(struct qcom_cpucp_mbox_controller),
+			     GFP_KERNEL);
+
+	if (!cpucp->controllers)
+		return -ENOMEM;
+
+	for (u64 i = 0; i < pdev->num_resources; i++) {
+		res = platform_get_resource(pdev, IORESOURCE_MEM, i);
+		if (!res)
+			return -EINVAL;
+		if (i == 0) {
+			cpucp->rx_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(cpucp->rx_base))
+				return PTR_ERR(cpucp->rx_base);
+		} else {
+			cpucp->controllers[i - 1].tx_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(cpucp->controllers[i - 1].tx_base))
+				return PTR_ERR(cpucp->controllers[i - 1].tx_base);
+		}
+	}
 
 	writeq(0, cpucp->rx_base + APSS_CPUCP_RX_MBOX_EN);
 	writeq(0, cpucp->rx_base + APSS_CPUCP_RX_MBOX_CLEAR);
@@ -173,21 +276,35 @@ static int qcom_cpucp_mbox_probe(struct platform_device *pdev)
 		return irq;
 
 	ret = devm_request_irq(dev, irq, qcom_cpucp_mbox_irq_fn,
-			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND, "apss_cpucp_mbox", cpucp);
+			       IRQF_TRIGGER_HIGH | IRQF_NO_SUSPEND,
+			       "apss_cpucp_mbox", cpucp);
 	if (ret < 0)
-		return ret;
-
-	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK, cpucp->rx_base + APSS_CPUCP_RX_MBOX_MAP);
-
-	mbox = &cpucp->mbox;
-	mbox->dev = dev;
-	mbox->num_chans = data->num_chans;
-	mbox->chans = cpucp->chans;
-	mbox->ops = &qcom_cpucp_mbox_chan_ops;
-
-	ret = devm_mbox_controller_register(dev, mbox);
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to create mailbox\n");
+		return dev_err_probe(dev, ret, "Failed to register irq: %d\n",
+				     irq);
+
+	writeq(APSS_CPUCP_RX_MBOX_CMD_MASK,
+	       cpucp->rx_base + APSS_CPUCP_RX_MBOX_MAP);
+
+	for (u64 i = 0; i < cpucp->num_controllers; i++) {
+		controller = &cpucp->controllers[i];
+		controller->parent = cpucp;
+		controller->chans = devm_kcalloc(dev, data->num_chans,
+						 sizeof(*controller->chans),
+						 GFP_KERNEL);
+		if (!controller->chans)
+			return -ENOMEM;
+		controller->rx_base = cpucp->rx_base;
+		controller->mbox.dev = dev;
+		controller->mbox.num_chans = data->num_chans;
+		controller->mbox.chans = controller->chans;
+		controller->mbox.ops = &qcom_cpucp_mbox_chan_ops;
+		controller->mbox.of_xlate = qcom_cpucp_mbox_of_xlate;
+
+		ret = devm_mbox_controller_register(dev, &controller->mbox);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to create mailbox\n");
+	}
 
 	return 0;
 }

-- 
2.43.0

