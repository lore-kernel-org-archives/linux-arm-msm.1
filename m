Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020221;
	b=jjSx0kw+0XGOuTzwvXihInY448yBkNOfAGWT5a4EXsWfdIK4HYNgbmTgE5fMgvd5WdoR
	 +m6yhYmPaxgqycfE2Otd5Uj7PyHGr1iQxr3HkREStC7MnQzCR0vAN72IgjfhALVakvo71
	 lGgiSRCZGU0beNEU+IPWru+L5/YeYdQPcJV1m60tghR2c3MNFBBX6yBJoE/vV88kX7Ohk
	 zB05KKzUCqx5NOz23TG39tI0NHa9mvHqM5BSF1+AR5etcI3+Z7U8PL50cmO5ZZIIQe1zD
	 dd/gAjt62QV2D76CjiB8g4gLR5hQyj9I/lZ/uS4WA2611VXK182hWPHzSmqIS9AIMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
	b=SAjC0TxzN96yyDHUDU87/nTUNacvxlqD6svWpVRG18AigY4B/AE27XmrFnKlOZ9eyhle
	 BpVuc4D5T1xHlvylU00jo6BqvRXC1QwuOrUAGmqyJmGaB/K89DmKX1bEiOWiKQb4t5Dx0
	 zPYZkDFnboxAGolQ5PZy0eFPYUKpynG9CJG74Ezoc7Eaejeul1JkP5jDf4JJyfGPfyOMZ
	 mC5lDdr7ACoFIGC6iMYZxJ/QNoM5ManFnn/dKzY+FtwMBlG9H4pDDBVzZrYO/fLxe8Ge3
	 5pCSw+XMaTTytb0LRg/EPOtDX6m0aD0VaT7zalXxYeDCc9RAWz1pwg8RNmlIUXzVpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WU/emnnQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEKZw3Oc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99809606A690
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99809606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WU/emnnQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEKZw3Oc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLlM3992132
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:30:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=; b=WU/emnnQJl+eEku7
	DY3yl5BxOK8usVSyB7uQE/yjtPmedzhgqWUyIpgZaYbgmqeb8FyFgtR21Km/mq3j
	zOeOO6/cZsTxVxYOkGONix2EQz8rNQBMfFM0JYoRio4NrPRTGz/snsTL6ARC+9Mv
	wJXWTY5fisAJz8VqNz31NwUZf/E/wiqHs2QqhHbEYrV8vDtkpieW1RepmDjG7z3j
	MRpOl/U1h/p1fOJV9X7smQMTtaO7CFgfb4YG+zi1w1Eux80RN+/Q4KoSO6QuGtpA
	LzoHpidBFJMV3323jKop6BDN3gBb17x2Vp17V39Xj4qpV1pRDsLEtwP9XJvb+yMc
	0ullvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1rnsk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:30:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso6470068a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796020218; x=1796625018; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
        b=WEKZw3Ocji3bkLzwjTeQoJR1ONlTytpjOstS/6K7sWVsUqyuKdRgus/D8yJzeGTMC7
         wyElCSDvV86cDJVLk8ql+ji17/e+imJqGxbjI4cSmXYPoX1CLRqMX8tsO1BoxlLukQrY
         bi13Me9LRK85a3IBbhoiOOekbPcc3mvKmUZnFQ7S5xyfK19cimmFqCJqtvQkdS5IZCRl
         oj0cDsAsL8U7E+3DerdbVXIsnR4l5HFcBm6Iiv6qZJVnufCCz5UWgRc6SFK7hfTTg1LJ
         /IEJG2ZNxPugVOR+ugA7CYxW2ydPLO1XdT9dcFLwWtl0+bY3jykodCnHfHkM1qoAab9E
         48SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020218; x=1796625018;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=574skLkLpP+vNEEQXqpnhNmQdxq4uZVP6DDdZV0ibVY=;
        b=F+2tNvhiiLBRpYwN7MypsPCjQl4Dbh/PjVOLMQLP8i6uyEC9UMQkfeefXCr1BfLNSQ
         qOCdJWQbB0cuahbiVfWptRDfdNijYRiJWd2NQ27+eU+/XlFzZIsXqc5t+vQP0tBSIht6
         talHH9aB+irng82Ss4ZJtHyNpc7TOPir4CIMzJ7OtzxhkO1O6SXwGkWi/WX8MteGL79g
         LgD/k7OxRi6ohqREBwayglGSZ1NCtKdp1+ysxFZRLtpviTpbNGxAr9914RNIP4Kly9PF
         61Q043K9t2fkJG2I81yEj1PhbKVZY5iyxTmevGJdMbUymhf10iajnufZvgGGjzGG5uzO
         dycg==
X-Gm-Message-State: APuU4Z8rjqSSppduWwmwtvVi60slpuRFC6WvjjalgX84X6Z25BLPIfPg
	NNbBh7qv2sAvjH965jNrj4+sUmJtDPreg2AkNmea2h2cMLB7mzSaTe+UqgfEVmjv2t0GCL0/dvu
	3y+0yis71kvqDYnGdHy3plw3uaLGXo4FXppdJN/5F9BWzTbelYL5PDdcFh1bYdTpAKzt1
X-Gm-Gg: AZFdTZfbboQEGVigVJi7H7BB0DeCnt8dxXNNaexB2bs6tf8TgCCwRZ0uVrWzMXjHoZF
	bDh/eZBM2uQc5s5xso8OAj8dAEKg++Y3jU0qowf5ViRIAOr/cEwR9dJ1OJlwh0bKxvJhrT+yWgq
	5oZ7qAvh5d31g251JlahkBIpAMcNolBheeyv9B1sUxG7adQovFvCM3ICnmQzLQ3BWUizZbWGmNG
	zkzrwUkZeOb1dX5h0dsXct+GvIaNZ21ewvOsBVL2/++tUOXOGb21xyAtNfln2RVPq1ArFC8ute3
	bg40iiv2D+b0iP3nqOKIDgrf/p335c3SyC6BdiJxIm+1DoMXJDxfIHtXfT+OoBdCUjiBUsooheG
	3DuvTnqYMnKCMAgHAmmb3gwGmuajgB+PDn3kbV28GLLlubuMl9HeeaThpZiHf7IBtfUFqwUkCHq
	wYtA==
X-Received: by 2002:a17:90b:2e8c:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b41c8e105bmr28440649a91.17.1796020217583;
        Sun, 29 Nov 2026 22:30:17 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3ad:d4aa:8559 with SMTP id 98e67ed59e1d1-3b41c8e105bmr28440615a91.17.1796020217032;
        Sun, 29 Nov 2026 22:30:17 -0800 (PST)
Received: from hu-mkshah-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm50553850a91.9.2026.11.29.22.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:30:16 -0800 (PST)
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:00:02 +0530
Subject: [PATCH v6 2/3] soc: qcom: cmd-db: add reverse address-to-name
 lookup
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
Message-Id: <20261130-rpmh-timeout-debug-v1-v6-2-72c91b569a26@oss.qualcomm.com>
References: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
In-Reply-To: <20261130-rpmh-timeout-debug-v1-v6-0-72c91b569a26@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Navya Malempati <navya.malempati@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020206; l=4099;
 i=maulik.shah@oss.qualcomm.com; s=20240109; h=from:subject:message-id;
 bh=XdDlyx4VAwXwHIqmkORqlhv99+xF2FncddTfVcxmCUc=;
 b=piet7Hh/U6m4GLJ5e4R1EAVjJhq7mnckFGVy/En4e54Fl26RUadC/+CiOZz5AVppcXnRUm8h1
 kQHk7k5+7jSBMFKcfkbMT3+MROjALGLaWN8w70CJiO3F/RMZoyqqG1c
X-Developer-Key: i=maulik.shah@oss.qualcomm.com; a=ed25519;
 pk=bd9h5FIIliUddIk8p3BlQWBlzKEQ/YW5V+fe759hTWQ=
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d17fa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1a8ZsbFLG5WLaQwJOl4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: tebCWbstSgIlZfe2xfH0E2aDzZIMwkVR
X-Proofpoint-GUID: tebCWbstSgIlZfe2xfH0E2aDzZIMwkVR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX1BMVyQ5UjG1b
 jH9J70V1V01DSehJNGN2WOgEqN6M6IbcKSOegcNSeoFhzuouiEFBiF3ipUm3ZYDUlueHIKEWIbE
 FqcoeXZ+czmQOONsuMTNL+PttOo4WP4ZmWcTWHykKw/Vt1om3vCPWistP05Q8Piq6q1OfkShzLO
 ycLQLPOewOonYTHkkbyet0ZDgKdrNm4l7GsqoG0Naeqgp5YsXa/uU2THYPuq63oDEd7WSKCDG5X
 eOiGKWChUd/fNfVqU395HTpGayTL4BE/U0VU/D+UvU8q3YoFGnehPBsHgMTk68pGuAXKoGr9mAi
 jzHmNYOhqlzmfK5V2W8DgDET7OSERSglUybAgT47enELcZsl3dpctq5XtOwdv01AvUD4G7KF0YZ
 O0VEQow2yi5k4RHw6tO+j1ESnhdww5fCQ5YWV59RwHQNRB0qLE9W/vEasUxMtm8WVOianPHxJos
 wF4Xtv/yCNb888GlbpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNSBTYWx0ZWRfX5zT5e9qg/PLh
 5qmDCktmisarD//4nXcTbAMBJOD+jLNpiy5toRNns81EYOD4OPNRZt+qfGbS8eIzJAcqYE7ZQNS
 u2mHNjpR25nzRYLl6+LD6oR1wTS/jWs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300025

RPMh resource addresses are opaque 32-bit values. While the slave ID
in bits [19:16] identifies the accelerator type (ARC/VRM/BCM), the
lower bits encode a resource index that is only meaningful when mapped
back to the human-readable resource name stored in the command DB
(e.g. 0x30000 -> cx.lvl).

Add cmd_db_read_name() to perform this reverse lookup by iterating
the command DB entries and matching on address. Unlike other exported
cmd-db APIs which go through cmd_db_get_header() (which calls
cmd_db_ready() internally), this function iterates cmd_db_header
directly for address matching, so it calls cmd_db_ready() itself.

For VRM resources,
which have up to 4 contiguous 4-byte-aligned addresses per resource,
the match uses VRM_ADDR() on bits [19:4] so that any sub-address
(enable, voltage, mode, headroom) resolves to the same resource name.

Also export CMD_DB_ID_SIZE so callers can size their name buffers
correctly without open-coding the magic constant 8.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
---
 drivers/soc/qcom/cmd-db.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 include/soc/qcom/cmd-db.h |  5 +++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/soc/qcom/cmd-db.c b/drivers/soc/qcom/cmd-db.c
index f1f9d947710a..d8c4f958107c 100644
--- a/drivers/soc/qcom/cmd-db.c
+++ b/drivers/soc/qcom/cmd-db.c
@@ -287,6 +287,51 @@ const char *cmd_db_hw_type_str(u32 addr)
 }
 EXPORT_SYMBOL_GPL(cmd_db_hw_type_str);
 
+/**
+ * cmd_db_read_name() - Look up the resource name for a given RPMh address.
+ * @addr:  RPMh resource address to reverse-look up.
+ * @buf:   Output buffer to write the resource name into.
+ * @len:   Size of @buf; must be at least CMD_DB_ID_SIZE + 1.
+ *
+ * Iterates the command DB to find the entry whose address matches @addr.
+ * For VRM resources, which have up to 4 contiguous 4-byte-aligned addresses
+ * per resource, the match is performed on bits [19:4] so that any of the
+ * sub-addresses resolve to the same resource name.
+ *
+ * Return: 0 on success, -ENODEV if not found or DB not ready.
+ */
+int cmd_db_read_name(u32 addr, char *buf, size_t len)
+{
+	const struct rsc_hdr *rsc_hdr;
+	const struct entry_header *ent;
+	int ret, i, j;
+
+	ret = cmd_db_ready();
+	if (ret)
+		return ret;
+
+	for (i = 0; i < MAX_SLV_ID; i++) {
+		rsc_hdr = &cmd_db_header->header[i];
+		if (!rsc_hdr->slv_id)
+			break;
+
+		ent = rsc_to_entry_header(rsc_hdr);
+		for (j = 0; j < le16_to_cpu(rsc_hdr->cnt); j++, ent++) {
+			u32 ent_addr = le32_to_cpu(ent->addr);
+
+			if (cmd_db_match_resource_addr(ent_addr, addr)) {
+				snprintf(buf, len, "%.*s",
+					 (int)strnlen(ent->id, sizeof(ent->id)),
+					 ent->id);
+				return 0;
+			}
+		}
+	}
+
+	return -ENODEV;
+}
+EXPORT_SYMBOL_GPL(cmd_db_read_name);
+
 #ifdef CONFIG_DEBUG_FS
 static int cmd_db_debugfs_dump(struct seq_file *seq, void *p)
 {
diff --git a/include/soc/qcom/cmd-db.h b/include/soc/qcom/cmd-db.h
index 34adc04eac94..d03d64f3407d 100644
--- a/include/soc/qcom/cmd-db.h
+++ b/include/soc/qcom/cmd-db.h
@@ -9,6 +9,8 @@
 
 #include <linux/err.h>
 
+#define CMD_DB_ID_SIZE		8
+
 enum cmd_db_hw_type {
 	CMD_DB_HW_INVALID = 0,
 	CMD_DB_HW_MIN     = 3,
@@ -31,6 +33,7 @@ enum cmd_db_hw_type cmd_db_read_slave_id(const char *resource_id);
 int cmd_db_ready(void);
 
 const char *cmd_db_hw_type_str(u32 addr);
+int cmd_db_read_name(u32 addr, char *buf, size_t len);
 #else
 static inline u32 cmd_db_read_addr(const char *resource_id)
 { return 0; }
@@ -49,5 +52,7 @@ static inline int cmd_db_ready(void)
 
 static inline const char *cmd_db_hw_type_str(u32 addr)
 { return "unknown"; }
+static inline int cmd_db_read_name(u32 addr, char *buf, size_t len)
+{ return -ENODEV; }
 #endif /* CONFIG_QCOM_COMMAND_DB */
 #endif /* __QCOM_COMMAND_DB_H__ */

-- 
2.43.0

