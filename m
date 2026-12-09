Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822984;
	b=U3ltaI8BFRtr3mT/uBQB/juRBQJ/AKIEFivdVSCQl4uISYYTbVts6rnhvCc5Bh3nSbIp
	 QRCaE2LbzFeuZqivfaqFPKh0JTKaRPp587MSPrYsquDOjn5qJdcqQtTYWlzcb5cnRQO3H
	 xBr53V1aIsSGOao/GX1y04WGxCtq+5BwxlB+2DwbNd4tgq8E9DCxNmOZuqFhmCRvjNJYA
	 7y+yIj4la5xGQYI7FULPuJlYAMn5OM5fXe2n+RSkemy32qDJCi6RE/dAcWuOtie346Fjn
	 AH2lvgtuoW+7mbUwPpdHfAr7srIJ4XPB29W38IKwTcgR7PoWgQe/+4FArJy/yIk9mxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
	b=s+kCe1eWMyIvUrMYVqIhGUZO8e2gUU2uzJyLHg3TllAkVQ+ysAMheNu9s94iFMrEXzjx
	 NToU4+EUV45egyyNjrybcI6RbwfIL0ha0a+c1G/wQNDdTxCKU0qQEY03SwfM6T5xOu+wR
	 3M5gJnsBmAdRu8S1wP485SCn5gIPcKLARAST0q8BIAuf64HKch0JQKXYkpRFtYUqpbwEy
	 M/I4OpdNsdbASA/LSgEM+bEICdWlotci5sTaRY45yXpg4jECejl78qOxWYHVjDbKuPjR2
	 tfAC7ZuLQy95QD47Z1CteZext676EEbrxPsw6vjRoN4+YwLOd7MwX+yYWO4bncojeGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oq845YAV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41610606A69F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41610606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hv3E44jC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oq845YAV
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWJg1407152
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:29:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=; b=Hv3E44jCS2juD9nu
	SXxZom/pYvSfeZvoGOLq46ZalP4V8m0AVGt5lhZuYAh3hCpw/c90pQVMBAdSgAFi
	dHizomd1/PmzCyhjIw8KMw7F/vQfSW/jx1SD6bIA5kqfGhJG79Hl7nxeccheXIVp
	3RlgIQe/n771u1ZFAgBRmG7y9oaGCeicwEMOcRipRcPk2Zdw6tpnHwdwv9Rsu7XE
	pAxeWEo48kbwG9zBQS+uzWcVowWqggbfAhGYJUXKikRPI8RlYUq+YsjqzkwRht2+
	xHZ8GVkGKzCKqWbjqYyIt+3g/HUGjtD/Mj8g6XymS59xiaVO+Mzwx2HiHgaTArNo
	LygDDQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresbkmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:29:43 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso157204285a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822983; x=1797427783; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=Oq845YAVhb6r1mQF/q0dyAtjNi92X4hdzJqnPuWCc5xyQVmiP5U2S9mfywdNKwmI4e
         Qi89DpFzCY1OMfPVEn22XP5vJt/mgfEjrBVGkmXM64LSi7RZr56kNlw1NrzHqaDWrlCb
         iPc/A4lIuFZEmjSfX2KyA+wyKEuWx8sfnMb6D71TeM2VYj9mTpLF4sRWnwRJ4xZPLZFC
         n8+Pz/fiO4+4vDx0Rkv12rM8XQwK6JAcWGim5b6qhasmsSrsi/wS8kCjsvawfm7bzFEM
         lZmtNUKcEJoTO0N+5moJc1cFAhzHrrtYaBXcoldgbCS4A+OSe6+i2jcDS//0Q9o+wTQJ
         bXFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822983; x=1797427783;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGCrCFsqFt4/+qrbDWunk4J8Up4V5Mi0PBrK0eCXlSA=;
        b=P0dUGtPlyDlStUR1XP6ZRYDCe0O+pvA3ERAbNYlKDZtIDTtViMWvFprCdxJfeHluDQ
         rHhPKvkTLBUCmXLAFHD7616WvkD2Na3GyC95SYQaeL66ngPonyqdGhZ/aQ+fBMa0LnJz
         a2k1vl+rnz9sBUSh6n4tNXDjYZf5WIw2vgnioLiEM3VeGNaYBe7aEb5qLp3Pxzwo46Os
         Q9oA7cdoDLMcOFOC7ByP1VnpImZf3R22SRWy9IBX03JoSaCM84uOXU3CKvLBPPMVXRGQ
         wYBDbqexRx567qXBiMnznATNiyhBppqyLY6m5P4ZVX5IdgAphjxpqJzLBYjCNF7TPLtL
         kXAw==
X-Forwarded-Encrypted: i=1; AL+hErGusctvvls0mEzK5RDtLVAJxy2phu3NUrWQtWUJQB3wzyDEgy/r13oCg6rdlhanGcLOycYlYfBPyv3lCwoN@vger.kernel.org
X-Gm-Message-State: APuU4Z+4uGogdGMtIWEtOe0QB6DgYRgM5F3pz/hI1A/1iyHy8/U9j+dY
	oGucx7K8fGtFAqjPf8A2Ab2yHK0TQRhyu/PonAIxwXPkqP/iQ9Rg8vxfCvSn5NQzqkHi2ws1I/0
	wvZ/DmLawi9q3oUEMVwZkayXLkaT4bw0sJfsKnBjNYij4DRYjpXMXum+Z8R+WOnmbhAWm
X-Gm-Gg: AZFdTZf1X51NMeZXLPLT1JCwQ1iHtILDMwR6T9QIa1vWzN1wB1ok8gEITwrp5isDaR3
	+jV7BSyQUWubbywH5RpHuUN9UsfhF6rm++gq8KtQXI/mI105hVp3EXybd3lUKdevSGwnub8Y4j/
	Ba9m3/RwY6Jig6DA2eKbFVgS66QTfJFQMWMm+g+NwIdl/ZQtGKXH91FHcqLFjjfIoF08BVxDoIx
	FVP8EdtQTLcvlR+9uR9SzTgZ3gdm4yousP5gWRA9g6QPmt3RoNm1zJchAZUGoYOBsuGRtpEoGRO
	dMtVDOdV1I6ce4rzPug0WEHvacgBAsvE7rgym7uHn+cvRLVo2KcbdfXGu54jis1OORqzDo2DnbG
	5koStWiA5LjTSkfbR7m8S4Vkaa7zIy+eeMsRNKhs4NOawj6BT+azqThACmAjmIBmn1TXnjKhi4R
	33cw5nfxY+GttktNOv97nzexZzgNXgYLAVZah+bscWHL10cN0npU98AJwfUNa6lv1eCO9lCMfTB
	2EJiHMRdmW5J9BQlhE/eDDelOV0
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34853641cf.12.1796822982235;
        Wed, 09 Dec 2026 05:29:42 -0800 (PST)
X-Received: by 2002:ac8:5d8c:0:b0:55c:a5d2:c1d5 with SMTP id d75a77b69052e-55e7da0f0a9mr34852871cf.12.1796822981586;
        Wed, 09 Dec 2026 05:29:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:35 +0100
Subject: [PATCH v16 1/2] block: partitions: of: Attach partition fwnode to
 the block device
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
Message-Id: <20261209-block-as-nvmem-v16-1-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX5g3UN6xiX5nR
 DXbb3Zz+80fE1V54bV69XcjpqX9+dt1VzF75Uvp+iJ9ldahG59BEfURtU3xMWsk+Z7sb4AbZCbu
 l2RBcu063s5RZiY+qjQXZeI9P0H/SaU=
X-Proofpoint-ORIG-GUID: QeaEtKBF1af2dmy467Qze8i9fcPfd6C5
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b1957c7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=1F9jiJWphyhxmvBvXugA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8pMt15p/yN8R
 UJWb/+wMUGhvMi/pOv16vc4FaITpQnNpK1DWabfqUaM3hj+BKlMRsBt8OBrqJQk0U71S7jka0vk
 0fCauupPp1s87xodpqNblEWmd3AAcXYnO9V9F2cLAsrlNewaA4yVgZ/nt/s+vUyH4ydSWDzR4hr
 s1c+QhKzlDQ/+6Bd8TtL+qyfHLyd80ELoD9jX0oNF25wB1zBte9onHX+FMEbrGNK3RIpzfxrTNe
 +7Wn9Y0ZzXU2eQn/56lv0HUzb1BdEav8yBlruFraoPdWKKbySsSg7chyVknDjddG/ZZd54+alRB
 EX3JxC58e7HweiXTruTrEyLppwzPoqT+F7yTHQuIF0ccye3L6iLFk/NZq7AcxtLUwFGf5+0VnJq
 ynAzDwetCtq3MGDAxzqg3m2rIO7P5hd34i9e3hCzZ1MQ0U0+liIvLXLIc/UAM+QR8DCUFWbt+ni
 q67+oE/GOcFQkOzyQNg==
X-Proofpoint-GUID: QeaEtKBF1af2dmy467Qze8i9fcPfd6C5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090050

The OF partition parser reads offset, size and label from each
"fixed-partitions" child node but does not associate that node with the
resulting partition block device. As a result a partition has no
of_node, unlike the whole-disk device which gets its firmware node via
add_disk_fwnode().

Carry the partition's device tree node through the parser and attach it
to the partition's block device, mirroring the whole-disk case. Only the
device tree node is attached, not the firmware node: no driver ever binds
to a partition, so it must not claim the node, which a device that does
bind one may need, such as an NVMEM layout described by that node.

This lets consumers describe per-partition properties in the device tree
(for example an NVMEM layout on a partition node) and look them up
through the partition device.

No functional change for existing users, partitions without a matching
device tree node simply get a NULL of_node.

Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 block/partitions/check.h |  1 +
 block/partitions/core.c  | 22 +++++++++++++++++++---
 block/partitions/of.c    |  3 +++
 3 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/block/partitions/check.h b/block/partitions/check.h
index b0997467b61a54a8a621b9c155c8329289649460..326081499d9a6be730dbd659c110449cfa06921f 100644
--- a/block/partitions/check.h
+++ b/block/partitions/check.h
@@ -17,6 +17,7 @@ struct parsed_partitions {
 		int flags;
 		bool has_info;
 		struct partition_meta_info info;
+		struct fwnode_handle *fwnode;
 	} *parts;
 	int next;
 	int limit;
diff --git a/block/partitions/core.c b/block/partitions/core.c
index b5c59b79ca7cbb28d4d93478ee1c80908f76ee9f..d609c424331b7857ca222fb06e68fc1a71bf47cf 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -11,6 +11,8 @@
 #include <linux/sysfs.h>
 #include <linux/ctype.h>
 #include <linux/vmalloc.h>
+#include <linux/of.h>
+#include <linux/property.h>
 #include <linux/raid/detect.h>
 #include "check.h"
 
@@ -110,8 +112,17 @@ static struct parsed_partitions *allocate_partitions(struct gendisk *hd)
 	return state;
 }
 
+static void drop_partitions_fwnodes(struct parsed_partitions *state)
+{
+	for (int i = 0; i < state->limit; i++) {
+		fwnode_handle_put(state->parts[i].fwnode);
+		state->parts[i].fwnode = NULL;
+	}
+}
+
 static void free_partitions(struct parsed_partitions *state)
 {
+	drop_partitions_fwnodes(state);
 	vfree(state->parts);
 	kfree(state);
 }
@@ -139,6 +150,7 @@ static struct parsed_partitions *check_partition(struct gendisk *hd)
 
 	i = res = err = 0;
 	while (!res && check_part[i]) {
+		drop_partitions_fwnodes(state);
 		memset(state->parts, 0, state->limit * sizeof(state->parts[0]));
 		res = check_part[i++](state);
 		if (res < 0) {
@@ -247,6 +259,7 @@ static const struct attribute_group *part_attr_groups[] = {
 
 static void part_release(struct device *dev)
 {
+	of_node_put(dev->of_node);
 	put_disk(dev_to_bdev(dev)->bd_disk);
 	bdev_drop(dev_to_bdev(dev));
 }
@@ -294,7 +307,8 @@ static const DEVICE_ATTR(whole_disk, 0444, whole_disk_show, NULL);
  */
 static struct block_device *add_partition(struct gendisk *disk, int partno,
 				sector_t start, sector_t len, int flags,
-				struct partition_meta_info *info)
+				struct partition_meta_info *info,
+				struct fwnode_handle *fwnode)
 {
 	dev_t devt = MKDEV(0, 0);
 	struct device *ddev = disk_to_dev(disk);
@@ -343,6 +357,8 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	pdev->class = &block_class;
 	pdev->type = &part_type;
 	pdev->parent = ddev;
+	/* attach the device tree node only, leave the firmware node unclaimed */
+	pdev->of_node = of_node_get(to_of_node(fwnode));
 
 	/* in consecutive minor range? */
 	if (bdev_partno(bdev) < disk->minors) {
@@ -449,7 +465,7 @@ int bdev_add_partition(struct gendisk *disk, int partno, sector_t start,
 	}
 
 	part = add_partition(disk, partno, start, length,
-			ADDPART_FLAG_NONE, NULL);
+			ADDPART_FLAG_NONE, NULL, NULL);
 	ret = PTR_ERR_OR_ZERO(part);
 out:
 	mutex_unlock(&disk->open_mutex);
@@ -564,7 +580,7 @@ static bool blk_add_partition(struct gendisk *disk,
 	}
 
 	part = add_partition(disk, p, from, size, state->parts[p].flags,
-			     &state->parts[p].info);
+			     &state->parts[p].info, state->parts[p].fwnode);
 	if (IS_ERR(part)) {
 		if (PTR_ERR(part) != -ENXIO) {
 			printk(KERN_ERR " %s: p%d could not be added: %pe\n",
diff --git a/block/partitions/of.c b/block/partitions/of.c
index 53664ea06b6540e3d1155141adaafac7286f2d21..4fc7c80c407de42b2b31be2c82e0e6bc2a30c9e3 100644
--- a/block/partitions/of.c
+++ b/block/partitions/of.c
@@ -3,6 +3,7 @@
 #include <linux/blkdev.h>
 #include <linux/major.h>
 #include <linux/of.h>
+#include <linux/property.h>
 #include <linux/string.h>
 #include "check.h"
 
@@ -62,6 +63,8 @@ static void add_of_partition(struct parsed_partitions *state, int slot,
 		partname = of_get_property(np, "name", &len);
 	strscpy(info->volname, partname, sizeof(info->volname));
 
+	state->parts[slot].fwnode = fwnode_handle_get(of_fwnode_handle(np));
+
 	seq_buf_printf(&state->pp_buf, "(%s)", info->volname);
 }
 

-- 
2.34.1

