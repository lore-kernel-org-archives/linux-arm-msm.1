Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108541;
	b=lrsWYXts4PCDujEZ8zR5qKK1PUpGAMTesNTx6OpQrFhNRjBHaaQIeV7KjmgkCpvKArIz
	 0l4aDwrB78YuBnAcxmik+TJVAkpsskk3avgySytJJqgkC6K5SS0psm+jOBQBaGHeJ44M0
	 4UIuYIzgFG6Ik685dDBl6G8nBTwRBpYwdbSiRgRgj51ZI0iH1D7zpj8fafBS2AOQAoJsa
	 oTt40SrIZnPOPgYe81ElHf7lY6YZd1+dD+HUjbiuCSrTBlt9ZuPczTJ/Zy7HWDvoF/uHk
	 b5qKAdC9ZBUxWmJRM0WyFuO9JABHgJUkAEX6OdE5kHgPBlueaH2anlTeUcamLRApIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=toodXziaZDj94gNfTvof+Ra+stE4WzhXNWIY77/4Szk=;
	b=mAO9S/BxpCDV6sYM+/Dv8LijQ/zmwgFCKCV1RhV5DH609FUNR8mJ8HXLubBdEMTeuMaM
	 SWeAT1LyoxmPaefkvK8OyQWps2sQWcXAIaTDIVoLQnP2kl6qlgCXaDWb0h+IIRMAPIDEz
	 lUVnzJsLNrh8ityoNGUdWQsewHpMQRqTFgVRqvA8EnNDBrD9vukFkAyBBAB2WCW79KopK
	 NrU1P6vQ5gje8/oThXbNAlnS5nE1g2d6LMumUN2x/shJpoZxbUHuSfRaB8+Vd3SdV6vb9
	 UqdK5ID1yVJBrB7lhkr2usyDWaHwlGHL2dEE4+K3+DzOY+/2KqVzk/tNw8i3eMFtaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PbGsskjv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mif5ym+q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028E6606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PbGsskjv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mif5ym+q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L0lO2784532
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=toodXziaZDj
	94gNfTvof+Ra+stE4WzhXNWIY77/4Szk=; b=PbGsskjvZKPAE0v9LustpfLS58w
	+3vup6cMxP0+T5ilVAEGJn7e/49Los/UYZgPLwbLqhLmzFS5n57DReewn5+MO2Uc
	m2QbN5x29ImjAI03vAjX0vA+dFELmsm6nx6WCzuVgJRgBP0RVfy3/N37iLfRdh6s
	6RoOrBaYXYRxqjiuQ++jgOxVQ75hrJtv5p5fjeHybUpWlcZxXpH9cV7d2lYUbQky
	+OeQFsCRP8G+SuBsdYVrJ7bi+bL6tLv900ZBxfMmuFmml6em6rF+SspARosl0fSr
	3n4oC8Ysk18O4yi5bjze4t9zUabzqC2Y0fmXEI1PoOMoYGsL6K0jUS0EWcg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx2c2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so70490285ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108539; x=1796713339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=toodXziaZDj94gNfTvof+Ra+stE4WzhXNWIY77/4Szk=;
        b=Mif5ym+qTBMJ8kN4QkCzSkyyUgjUCZ0MPiRr6LIyD+wx9cLTAHliYRk3nZG1Vhy3tW
         SVyxlgCuMQP29jaEQqaRCIKBerr5wYtxatzzdi3MGaxe9FxPI37K9OJu0WS9Zlb/3q26
         fo9adq0/C15EOYsWxcrorf8puFki9P7g2RevC/ucaNh6T/VhBVLXEv5ZBGOflxDrw2zS
         jMEiP+QyMILizgHLmzHjYqBX5JqWusrIpUHymCggYcma0V8ktjNSB5DhrPWkdhXwrKss
         Rwll8sF2jHCYZ7EF2Y08yzJRHzl8WiGYHRfgAhkrX6ONrVCiKk8+evzWJh6QJse9GA1C
         KZzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108539; x=1796713339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=toodXziaZDj94gNfTvof+Ra+stE4WzhXNWIY77/4Szk=;
        b=dYfSP4la0hcmHamTZ4PPf8J0mwr/n6cM7rS9y2zhDACwnbcwFrYPp/9qXc3++CLpb/
         uWu0JjE6ffTKjM8PSe/sfRHpVNpU0znrk79j1Y0m+cQ8CRWYofW4YrpvQrwUYZzTVjrS
         ypOqni6eaWV2gfzX6Q87s5mXrUBjf9Y7Lq4SQsAej6WkfX7jAHrg1k9rso5WOikVUCdU
         2Wl3PrLWWU5OyRa7mPfEnbBdDrq83wHb5cpzFU/W8cZWXM/59+r8Do536MiEwuzlyS03
         HCb/CBctg8s5mD9vmoWZOdXLvNeYllD+tYZbiggX3cziZMaNvR/MNCFs6vHq67wRfKu4
         rBmw==
X-Forwarded-Encrypted: i=1; AL+hErG+a7aJknVrjG2WbG2dNsu76BY748x7WkW6t9BWU7Q059jCaIfWeOHYdJmWzvkXds2SaFMVTGQIhOtMxGky@vger.kernel.org
X-Gm-Message-State: APuU4Z8fmvjrqgpkZ82J7UXq6QSNvSnFfXkRqx3/neq1O5dUDaEu2S0C
	sDPAxuUEA4Zaja97sCfejQoNXPKlz/7xqNcnB3ZnXPLSOH2YjqRokakZ8a3w5HjUZLqJJ371FGI
	DjO3WHnKTkvapUDqC/ALP752cRDmPG45SIXWxFKQ/PjwxVWnwb4Uq+tdUOc8JMfoUxqeL
X-Gm-Gg: AZFdTZcoYSfyu0kFDMa/XrCxUTAxtL+0+YndpzgetRfm7Gq4aLu30JLYPLMKplWGGMC
	6eXV6RYeUAd5+G88Fou9r7mZ+4ZYqdwfywIbZlUc6Mq75JLNRW/mOX+C5uGEowhgmps41YPN+jd
	xdKzxgIMduo2FMK1OLuksNjqqf4TlozAAnsDpu+oe9zX63nGE4j/gnDMHWwUPluqnbh5/S7n9RH
	2eo9ZmVAVGRmM2Sji7o/Bs2uHU9zMyGZoQWp/SLLAeJtdRWFNLxdulgUZw1eY4tGbnsMzzLaf23
	Wpmx2+JrlQUOc9TxTI5EnHxPMjV+6edj1tGzhlubfz1PSnZq6W/Er/eELogfkvnbvN97OU62dBt
	TnRArbXsK/Wc4eZJxd8rVIOiLXXiMDUCDR8FWb4p1/e1fmiyp2w9rEKrUIBHwk+leFzZ/CMnUpS
	8jqbgPj1iREvZKFyrVnzF28Mv9XTfZFRVS
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f03f1ba92amr397917905ad.44.1796108539290;
        Mon, 30 Nov 2026 23:02:19 -0800 (PST)
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f03f1ba92amr397917545ad.44.1796108538751;
        Mon, 30 Nov 2026 23:02:18 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:18 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 4/8] rpmsg: qcom_glink_ssr: Suppress cleanup notify between cluster siblings
Date: Tue,  1 Dec 2026 15:01:33 +0800
Message-ID: <20261201070137.360878-5-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e70fc cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=fZP0s7_--jJOlgppkoIA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: fDs3OY7_4JuaNAvUrSmZa17wPS0YKUak
X-Proofpoint-GUID: fDs3OY7_4JuaNAvUrSmZa17wPS0YKUak
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXxmy7R69lZ3Rl
 j3XWljLTTX+yybQx8pxtqKcM1nKcZDfOYXlYsbR8cHO4NVa9q9xevvNVvYfUnttGkOpRRmr8tvL
 tPAunxRU9QElU3hDQQTob6lhYeL6M8o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX5J2ry0utAVLH
 MKXlF7IJJFsMU4k8wcxGHAUTrtakjzL6ifq/OZV2sqvfJVudNIQqDtOaEl2RklQEOssuAxOAnNT
 nk4mvIqxmDslZb6mVNf0gW1WEkjBkjnIgCzotU9YcCsZGdfBZEikxXEGR1LlC0UDWBVUdfCgCCg
 N+/pX+L8LwJmdXIWhi90Msxzz07fnBitaFA+Xa+4vrU0WqU5cxHJqXUYd2nQsB+2sZBLnkX5Ge8
 KU8z3kKyMP9/GiW9IiAJ84VLEFTC+LUrhHDt+kdEzdticmLBnNu+qH2dmR66stlVfF3J48Tr/55
 fa0A1Jpq5Hzlk1xqmQYLToOF5qdrtuyBYLrcNTaGN0HF94lV84wNvbsuIe+L4/e+n8Q/Ssn5Kqr
 AFj/3tI6R7DjrudA7WpNXffJ3y5VKFsuqx2UL8ZU117n4zawnLJF1Ma2szcd8UGFZ1qC4WhAqWA
 vfDkNrfcuU12SL4rxCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Like qcom_sysmon's SSCTL notify, clustered remote processors (e.g.
Nord's HPASS ADSP0/1/2) cannot handle the glink_ssr DO_CLEANUP
broadcast sent to siblings whenever one of them starts or stops,
leaving qcom_glink_ssr_notifier_call() to time out waiting for
CLEANUP_DONE.

Pass the stopping remoteproc's cluster identifier through
qcom_glink_ssr_notify(), and plumb each edge's own cluster identifier
down from the remoteproc that registers it, so that
qcom_glink_ssr_notifier_call() can skip the DO_CLEANUP send when the
sender and the receiving edge share a cluster. As in qcom_sysmon, the
suppression is done on the receiving side, so that a cluster member
keeps sending DO_CLEANUP to, and receiving it from, remote processors
outside its cluster. Edges with no cluster set are unaffected.

The receiving edge's identifier is carried in struct qcom_glink rather
than looked up from the rproc that owns it, so that glink_ssr does not
have to reach into struct remoteproc: RPMSG_QCOM_GLINK does not depend
on REMOTEPROC, and the identifier is deliberately opaque to keep the
two subsystems independent of each other.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_common.c  |  7 +++---
 drivers/remoteproc/qcom_common.h  |  2 +-
 drivers/rpmsg/qcom_glink_native.c | 26 +++++++++++++++++++++-
 drivers/rpmsg/qcom_glink_native.h |  5 ++++-
 drivers/rpmsg/qcom_glink_rpm.c    |  2 +-
 drivers/rpmsg/qcom_glink_smem.c   |  5 +++--
 drivers/rpmsg/qcom_glink_ssr.c    | 36 ++++++++++++++++++++++++++-----
 include/linux/rpmsg/qcom_glink.h  | 10 +++++----
 8 files changed, 75 insertions(+), 18 deletions(-)

diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
index 5294e327f158..13458bda6b24 100644
--- a/drivers/remoteproc/qcom_common.c
+++ b/drivers/remoteproc/qcom_common.c
@@ -217,7 +217,8 @@ static int glink_subdev_start(struct rproc_subdev *subdev)
 {
 	struct qcom_rproc_glink *glink = to_glink_subdev(subdev);
 
-	glink->edge = qcom_glink_smem_register(glink->dev, glink->node);
+	glink->edge = qcom_glink_smem_register(&glink->rproc->dev, glink->node,
+					       glink->rproc->cluster);
 
 	return PTR_ERR_OR_ZERO(glink->edge);
 }
@@ -234,7 +235,7 @@ static void glink_subdev_unprepare(struct rproc_subdev *subdev)
 {
 	struct qcom_rproc_glink *glink = to_glink_subdev(subdev);
 
-	qcom_glink_ssr_notify(glink->ssr_name);
+	qcom_glink_ssr_notify(glink->ssr_name, glink->rproc->cluster);
 }
 
 /**
@@ -258,7 +259,7 @@ void qcom_add_glink_subdev(struct rproc *rproc, struct qcom_rproc_glink *glink,
 		return;
 	}
 
-	glink->dev = dev;
+	glink->rproc = rproc;
 	glink->subdev.start = glink_subdev_start;
 	glink->subdev.stop = glink_subdev_stop;
 	glink->subdev.unprepare = glink_subdev_unprepare;
diff --git a/drivers/remoteproc/qcom_common.h b/drivers/remoteproc/qcom_common.h
index b0e7e336d363..7136494cbfba 100644
--- a/drivers/remoteproc/qcom_common.h
+++ b/drivers/remoteproc/qcom_common.h
@@ -14,7 +14,7 @@ struct qcom_rproc_glink {
 
 	const char *ssr_name;
 
-	struct device *dev;
+	struct rproc *rproc;
 	struct device_node *node;
 	struct qcom_glink_smem *edge;
 };
diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
index f848ab46161d..845031b4f25f 100644
--- a/drivers/rpmsg/qcom_glink_native.c
+++ b/drivers/rpmsg/qcom_glink_native.c
@@ -122,6 +122,8 @@ struct qcom_glink {
 	unsigned long features;
 
 	bool intentless;
+	/* Cluster identifier of the remote processor behind this edge, or NULL */
+	void *cluster;
 	wait_queue_head_t tx_avail_notify;
 	bool sent_read_notify;
 
@@ -1889,7 +1891,8 @@ struct qcom_glink *qcom_glink_native_probe(struct device *dev,
 					   unsigned long features,
 					   struct qcom_glink_pipe *rx,
 					   struct qcom_glink_pipe *tx,
-					   bool intentless)
+					   bool intentless,
+					   void *cluster)
 {
 	int ret;
 	struct qcom_glink *glink;
@@ -1904,6 +1907,7 @@ struct qcom_glink *qcom_glink_native_probe(struct device *dev,
 
 	glink->features = features;
 	glink->intentless = intentless;
+	glink->cluster = cluster;
 
 	spin_lock_init(&glink->tx_lock);
 	spin_lock_init(&glink->rx_lock);
@@ -1937,6 +1941,26 @@ struct qcom_glink *qcom_glink_native_probe(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(qcom_glink_native_probe);
 
+/**
+ * qcom_glink_ept_cluster() - cluster identifier of an endpoint's edge
+ * @ept:	endpoint to query
+ *
+ * Return: the opaque cluster identifier of the remote processor @ept talks to,
+ * or NULL if it is not part of a cluster or @ept is not a GLINK endpoint.
+ */
+void *qcom_glink_ept_cluster(struct rpmsg_endpoint *ept)
+{
+	struct glink_channel *channel;
+
+	/* The glink_ssr driver may also bind to a channel on another rpmsg bus */
+	if (ept->ops != &glink_endpoint_ops)
+		return NULL;
+
+	channel = to_glink_channel(ept);
+
+	return channel->glink->cluster;
+}
+
 static int qcom_glink_remove_device(struct device *dev, void *data)
 {
 	device_unregister(dev);
diff --git a/drivers/rpmsg/qcom_glink_native.h b/drivers/rpmsg/qcom_glink_native.h
index 8dbec24de23e..8544f4f5c545 100644
--- a/drivers/rpmsg/qcom_glink_native.h
+++ b/drivers/rpmsg/qcom_glink_native.h
@@ -29,12 +29,15 @@ struct qcom_glink_pipe {
 
 struct device;
 struct qcom_glink;
+struct rpmsg_endpoint;
 
 struct qcom_glink *qcom_glink_native_probe(struct device *dev,
 					   unsigned long features,
 					   struct qcom_glink_pipe *rx,
 					   struct qcom_glink_pipe *tx,
-					   bool intentless);
+					   bool intentless,
+					   void *cluster);
+void *qcom_glink_ept_cluster(struct rpmsg_endpoint *ept);
 void qcom_glink_native_remove(struct qcom_glink *glink);
 void qcom_glink_native_rx(struct qcom_glink *glink);
 
diff --git a/drivers/rpmsg/qcom_glink_rpm.c b/drivers/rpmsg/qcom_glink_rpm.c
index 62d3f9bf9d33..7dfc8ba0a8c4 100644
--- a/drivers/rpmsg/qcom_glink_rpm.c
+++ b/drivers/rpmsg/qcom_glink_rpm.c
@@ -346,7 +346,7 @@ static int glink_rpm_probe(struct platform_device *pdev)
 					0,
 					&rpm->rx_pipe.native,
 					&rpm->tx_pipe.native,
-					true);
+					true, NULL);
 	if (IS_ERR(glink)) {
 		mbox_free_channel(rpm->mbox_chan);
 		return PTR_ERR(glink);
diff --git a/drivers/rpmsg/qcom_glink_smem.c b/drivers/rpmsg/qcom_glink_smem.c
index a35f41cb2e01..adaa1ef27aca 100644
--- a/drivers/rpmsg/qcom_glink_smem.c
+++ b/drivers/rpmsg/qcom_glink_smem.c
@@ -225,7 +225,8 @@ static void qcom_glink_smem_release(struct device *dev)
 }
 
 struct qcom_glink_smem *qcom_glink_smem_register(struct device *parent,
-						 struct device_node *node)
+						 struct device_node *node,
+						 void *cluster)
 {
 	struct glink_smem_pipe *rx_pipe;
 	struct glink_smem_pipe *tx_pipe;
@@ -345,7 +346,7 @@ struct qcom_glink_smem *qcom_glink_smem_register(struct device *parent,
 	glink = qcom_glink_native_probe(dev,
 					GLINK_FEATURE_INTENT_REUSE,
 					&rx_pipe->native, &tx_pipe->native,
-					false);
+					false, cluster);
 	if (IS_ERR(glink)) {
 		ret = PTR_ERR(glink);
 		goto err_free_mbox;
diff --git a/drivers/rpmsg/qcom_glink_ssr.c b/drivers/rpmsg/qcom_glink_ssr.c
index 950f711a47ed..3f22cd48c81c 100644
--- a/drivers/rpmsg/qcom_glink_ssr.c
+++ b/drivers/rpmsg/qcom_glink_ssr.c
@@ -11,6 +11,8 @@
 #include <linux/rpmsg/qcom_glink.h>
 #include <linux/remoteproc/qcom_rproc.h>
 
+#include "qcom_glink_native.h"
+
 /**
  * struct do_cleanup_msg - The data structure for an SSR do_cleanup message
  * @version:	The G-Link SSR protocol version
@@ -55,16 +57,34 @@ struct glink_ssr {
 	struct completion completion;
 };
 
+/**
+ * struct glink_ssr_notify_data - payload of an SSR notification
+ * @ssr_name:	name of the remoteproc that has been stopped
+ * @cluster:	cluster identifier of the remoteproc that has been stopped,
+ *		or NULL if it is not part of a cluster
+ */
+struct glink_ssr_notify_data {
+	const char *ssr_name;
+	void *cluster;
+};
+
 /* Notifier list for all registered glink_ssr instances */
 static BLOCKING_NOTIFIER_HEAD(ssr_notifiers);
 
 /**
  * qcom_glink_ssr_notify() - notify GLINK SSR about stopped remoteproc
  * @ssr_name:	name of the remoteproc that has been stopped
+ * @cluster:	cluster identifier of the remoteproc that has been stopped,
+ *		or NULL if it is not part of a cluster
  */
-void qcom_glink_ssr_notify(const char *ssr_name)
+void qcom_glink_ssr_notify(const char *ssr_name, void *cluster)
 {
-	blocking_notifier_call_chain(&ssr_notifiers, 0, (void *)ssr_name);
+	struct glink_ssr_notify_data data = {
+		.ssr_name = ssr_name,
+		.cluster = cluster,
+	};
+
+	blocking_notifier_call_chain(&ssr_notifiers, 0, &data);
 }
 EXPORT_SYMBOL_GPL(qcom_glink_ssr_notify);
 
@@ -100,18 +120,24 @@ static int qcom_glink_ssr_notifier_call(struct notifier_block *nb,
 					void *data)
 {
 	struct glink_ssr *ssr = container_of(nb, struct glink_ssr, nb);
+	struct glink_ssr_notify_data *notify_data = data;
 	struct do_cleanup_msg msg;
-	char *ssr_name = data;
+	void *cluster;
 	int ret;
 
+	/* Cluster siblings' firmware can't handle peer SSR notify; skip it */
+	cluster = qcom_glink_ept_cluster(ssr->ept);
+	if (cluster && cluster == notify_data->cluster)
+		return NOTIFY_DONE;
+
 	ssr->seq_num++;
 	reinit_completion(&ssr->completion);
 
 	memset(&msg, 0, sizeof(msg));
 	msg.command = cpu_to_le32(GLINK_SSR_DO_CLEANUP);
 	msg.seq_num = cpu_to_le32(ssr->seq_num);
-	msg.name_len = cpu_to_le32(strlen(ssr_name));
-	strscpy(msg.name, ssr_name, sizeof(msg.name));
+	msg.name_len = cpu_to_le32(strlen(notify_data->ssr_name));
+	strscpy(msg.name, notify_data->ssr_name, sizeof(msg.name));
 
 	ret = rpmsg_send(ssr->ept, &msg, sizeof(msg));
 	if (ret < 0)
diff --git a/include/linux/rpmsg/qcom_glink.h b/include/linux/rpmsg/qcom_glink.h
index bfbd48f435fa..6591d016e8cb 100644
--- a/include/linux/rpmsg/qcom_glink.h
+++ b/include/linux/rpmsg/qcom_glink.h
@@ -8,22 +8,24 @@
 struct qcom_glink_smem;
 
 #if IS_ENABLED(CONFIG_RPMSG_QCOM_GLINK)
-void qcom_glink_ssr_notify(const char *ssr_name);
+void qcom_glink_ssr_notify(const char *ssr_name, void *cluster);
 #else
-static inline void qcom_glink_ssr_notify(const char *ssr_name) {}
+static inline void qcom_glink_ssr_notify(const char *ssr_name, void *cluster) {}
 #endif
 
 #if IS_ENABLED(CONFIG_RPMSG_QCOM_GLINK_SMEM)
 
 struct qcom_glink_smem *qcom_glink_smem_register(struct device *parent,
-						 struct device_node *node);
+						 struct device_node *node,
+						 void *cluster);
 void qcom_glink_smem_unregister(struct qcom_glink_smem *glink);
 
 #else
 
 static inline struct qcom_glink_smem *
 qcom_glink_smem_register(struct device *parent,
-			 struct device_node *node)
+			 struct device_node *node,
+			 void *cluster)
 {
 	return NULL;
 }
-- 
2.43.0

