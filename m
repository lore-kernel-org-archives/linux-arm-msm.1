Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908399;
	b=kBXh4wLoWg+dXokGEIvayAxBpdlc9QSl9p80758dG9enoBxCairxM+K32Y8Lno10TgMz
	 v3A/kiOPis5VzGbLp93V14J5vuv0vKh7lMNJz5S6VNKiXFitVI5cEwt15csb4HNn+BnMP
	 xfzFrsgxo+uoa8I2j4jwTY5Bf/bf6qF19B5LzVaFW6NKyQ2hrh4O+h9GmIsOU17vpuvfT
	 eQ2MnlpYhiavcrupvcgekoTvmjQGIH908k7uN8zBwS+np9BK3qs1dW3B+02ARLN/HdlDs
	 VOxn1bXpazJBVVwB7d3Rw0zdJPsnmjhx6vMfGM+RqHjwGMdGa9nqSICvhxBm9wroe4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gEFe2m1vGNHCb3Wk9f8TJV7U3ZHDcY6H4vSozgDyWz0=;
	b=C+A56gLveaeaHSGvseC8qeLN83nKcy0iUGrtVq3g6cA/k5JJuXJz7dpK3eTy/OWyeW3H
	 Dgrn5temhooTEkxE8TSr6A6kNyJ4W2gzROOn/UnTNKq8s5/wpCH42Dq9/kEDANnaJARq5
	 0pDTckDQKo08DW3S2ZnmwVuM0J4HMQ+DzjezeL58JWsaAcGjjDWXkclCqah1Uz/VRseU9
	 jfeWhgdktJYthcyJP6W96FwK7XSJbUZycHuUY5jqKux/ZeuPGlKb1RLPvywg52dxxIgqW
	 Guqx6ZYznA6VRD1dKZW6kJUeXQGGNNm4iQ6S7/Qs985o/lD0q6iSY1wR6Dk3xV5ATwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dERP3d3n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A86ANP8J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C25606A682
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C25606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dERP3d3n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A86ANP8J
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACsF0W3749434
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:13:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gEFe2m1vGNHCb3Wk9f8TJV
	7U3ZHDcY6H4vSozgDyWz0=; b=dERP3d3nNgsrJt1sKUxA7MFtCTxsOVaiauIZKV
	OFOI5vYem0to8HxQ4It+qoqIQ+42QK3blYkqyUSdyOjialZOa3uBDmNG6LneZl3e
	MwHhk61yo/nGaS1gxbOb1dlaxUurLSyYOBfYxqz4mkcOiaAGJTGva7ogTgQRb3QN
	b0tZf0pc2jAuMmXQgMrphkYLX2RmkkSNF74Zj9cVaTRQ1++xns1gP6O/3rs8MpMa
	X2LLqZpfjX0KGeByuHZ7/IR/P/ko7j0/+BbnBXQDHhE4NLx6x20x++WWe12AI0MN
	WZiN01eL54oliCY31xXCQ748XNJWhd7KcUhkST5Eu23/BwXA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph90d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:13:17 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so170722241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:13:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908397; x=1797513197; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gEFe2m1vGNHCb3Wk9f8TJV7U3ZHDcY6H4vSozgDyWz0=;
        b=A86ANP8Jq+CHMKu2NH4r9w+i+o0KAS9GeJznAuvVLJtHYbKggV2DFaB+qq7CB138YG
         LLUYRChbKirATlZAlbKECq2BtYbcQ6lQSkVy8JXzVM0keA/CtZN6eJJk7sheSOpF0bPX
         lG7cminliWC6bfqDqWpYNsoqjS/vZ45nF5pnJklf6lGeq62ciIuVB9/V67pW+vHAYPQ9
         og8IwZV0tnGAbeDeop62UxU26MkayPs1sX3N81Z2S/C1Cygi3hkBPEmGyDzrT2XvnKA5
         oIKVk60OxgIxarik7NvTWSyr/1d+s4pcIJ1L7P0gQz4QNfhsKOu5Md2tUyLced45sYjg
         GMtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908397; x=1797513197;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gEFe2m1vGNHCb3Wk9f8TJV7U3ZHDcY6H4vSozgDyWz0=;
        b=zz8Uat/R5vKYbM3aQW+fXvvAI2b0XpJNKWJCSkPDKDPjHU8pt99yoq2nhheCAEhdXt
         PgoDLvFTj4xLKF/fYD3wuLN60J/h58CS4RkkRwpTuppBhRlI4hU93hfwpME2Z0d4dlN6
         2yMON8Bnq2Le7W17bj7WofJv/u5MYEelnaIVVWhdaRv34ptuM2ZwbMrONlrAFsZhpu/w
         reQyQKmTwiEV7+wbz/BM3j5A4fj4UhpPEW8QonrNXJ7HmTr13DzxH5YmRXbjHFJRveZy
         nD42A+Qj/PFbzp1jpvT8I6FuOXXS/SOXv3kLiNfI/Juchdgs12zmMY1T+k+/nppohjPY
         bkaw==
X-Gm-Message-State: AB4q+uE/UtFw+VZ2WKbw2PUhtPJGQJHdNVyZEisYw3xPw5lf99uv+TPE
	wIOrlR2g3gBhRBnIK6y4sKkNOTC2crk1NCmDs6F8Ive9u5i2jwryo0NJIrHhLNJiD7UjFS0YLsB
	V/wMetVv3oe05W1HpY8lPgThj1oZhoX66oZIryzVbZDkZmZnHyFVzdWWgjdtHMKhlp67q6SEOHv
	B8
X-Gm-Gg: AZFdTZfb3Yh0tRpuzqqdfmVO9M3nS/qPEC85YGL/9mM83lYiqWF/QY+Ef5TVpn7JZiF
	nbOe4LfaLIeIGUw3KASJZjZcRZrMTIxvQ3Zmzcf3sBAgXEKfxZwtEDt/h3N/RxH+rtH5z5NC1hJ
	gbSuaEQae908ZhXnpkeHAki/xslqEo32BSR4SS3hrodMf9hbE0FwJrG+Y1oUQGAva/DNmmsNA0z
	U1vv/7PBr+NzIzs0toBKrEoPYMi57YRaGa/Dg7A8vvs52p80Fqs3cizyeguy4an9gYlKl9Clcf4
	nnhEErkWna+Xt/I17/yr80SNrYsfzlIjKZ/wb2uaMj42c6ZLmPadrgqrJN1tJBMTnMxyv4JP2d9
	4lz7fSa6y0WtXLoOZyrOMuynQNCdXXclAc0fmzXJj9piCPFVyNI2/eCq0
X-Received: by 2002:a05:6102:3ed4:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db48efc41fmr3661178137.15.1796908391741;
        Thu, 10 Dec 2026 05:13:11 -0800 (PST)
X-Received: by 2002:a05:6102:3ed4:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db48efc41fmr3661146137.15.1796908391052;
        Thu, 10 Dec 2026 05:13:11 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167be0598sm7135640f8f.3.2026.12.10.05.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:10 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:13:08 +0200
Subject: [PATCH v2] spmi: pmic-arb: Set the interrupts up again when
 restoring from hibernation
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
Message-Id: <20261210-b4-spmi-pmic-arb-restore-hibernation-v2-1-3ab6baab6d3e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr0K6dggtFaor72FYlDJIjVDsANEQ7
 m6Lce9ifvKTn/dmZYTeIrFzsjKPiyXrhlDEIWGm08MNwTahM5GJgmcih1oCjb2FcAa0r8EjTc4
 jdLZGP+gpAEBlpdaykFydFAuo0WNrX7vmWn07zfUdzRTZcdHZSHnvfyw87n7K4j/lwoHDsRUyV
 40pFc8vjih9zvphXN+nIVi1bdsHWnOUTvEAAAA=
X-Change-ID: 20261023-b4-spmi-pmic-arb-restore-hibernation-807aa4641898
To: Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Stephen Boyd <sboyd@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4095;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=UceptD2qs4n52o6U6Hl5FnbLdBGvCKQuZLm0s6sDbjg=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGqVk++QlgLdT1JEtbwPPIsAzQGV1xt3mZhcFw
 fQaym+SOgWJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxqlZAAKCRAbX0TJAJUV
 VlcTD/wPjIgmJpNP1f9UfJWBpwPoxhQdnr9okBZqqCsXFJoWGwTLtWcagLbed0i8BgJobs0no+A
 tksBDo7aYoG+ARkzMeX+4+Z0MT6GkpOvYx7GX59joA1fNw0S26YC6cCMlgIHlLW23/od23cpHx3
 XF057iXHLQ2K+9t1lCgD0BZAtsCP0VuisDGU5/kZpck0SkPWOFk+o1BxEkcbGS1fAILXXrcXrcW
 iqzX/ZQqIBxNU/hBTa6jG11zVugnfJ2TC0mv5q0WMlAhWgEUVxBqeYvqIaT/x1klccziiYEt4cp
 N1EOCfiX6cSy1J8RtA1lwGwdoc9uGFiyzTmTJG+fD8pxzny88lNE51HYnliLRhWd+aws0l3unuo
 H8N41r5FIMER8+AGP/ZUbTLzqqKXu0ken5vKv4B/tgg1wgEpk3oZ7p2V4/yaqaoAyY6+P8eVjA3
 T1xY5ZhkwVfrZgGO0sHJE8emwotQq3Rl44mxHWzyOCCNeiWdxUp21P7SXLVqwEBmARMli3Dy7j+
 f8eHUtLTovw8FvOwF3OJkHkAGaXKEHaRu/VM4F5szsSyWfmQ+2INiYJU+g9zPWN7K4i28UPwZ/Z
 c7ANX8qmG3pJyqYY9Sm+dA6B6/kU2uszqHKIPe8rc9O28NE1iQh+yAAHA5jONXekqa80LTsUuG6
 h8o2Crd0r3WWN8A==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX2YcuSoMV+h6n
 NEHJGLt9AvfA1mI16uXNsXNYYtA4KSJwTdpX8VvS9WbL9r4ve6Z8qaYBQi5weHzliWqagj2DTg/
 MUAll9AbuY2QjKB8GTjY1RKBVVgohp5Or6fbc8cEt9Jcnx2jMYIdai7P2ZBhJ8dY1mFUZtAmx3I
 zjRYNF/mkY/t+vfiGZXxxjf/sP1D+6kCQfALBA21D8FSYYVqcYaPJTsr2U/hwuThkc+fxgtfRnM
 0hszQ4FzofDMV+IXlG65lTMZVwaBk0s+f0bRSNJJO2SyjMNrkANWmIxSF3KLn64bG0pjoO967aE
 XQQp01CqlcWHKuZTGtUmJBRfM05azbjQhLwEdyQHIEloEBsOj0nfAABWo/RM6Y78U9fjJIL4MWE
 1It2P+c0sFTvttT7uvLU0oFm+7QbbRs1kr08HVcdBnNe1i1p7r0nXJd2vDmpO26mhnmKCvYijrg
 8SsHC1nL6v6mYEqfATQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXzxcx9zVcNqhW
 7Zu5UlLu08b4ZvRxVRnZQSISl+SpBwDyRnSTuGoUF+EOMHaMYfCBnVs6H6wb8otsPp334rbm5wc
 +KOxP7UogmWXeP0r9wdr/VEBsXWaJEA=
X-Proofpoint-ORIG-GUID: P_YQ6-Bp3zOdMqPYda47WrsnabLjhy0I
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1aa56d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=gULSp4nZ3xnbK8Yvv1gA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: P_YQ6-Bp3zOdMqPYda47WrsnabLjhy0I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

A hibernation image is restored after a power cycle, and after the
kernel that loaded the image has set the PMIC interrupts up for itself.
Neither matches what the restored kernel remembers: an interrupt it
uses may be disabled, have another type, or be latched in the PMIC from
a state nobody acknowledges. On a Qualcomm Glymur CRD the temperature
alarm interrupt then fires forever once the restored kernel runs:

  irq 293: nobody cared (try booting with the "irqpoll" option)
  handlers:
  [<...>] irq_default_primary_handler threaded [<...>] qpnp_tm_isr [qcom_spmi_temp_alarm]
  Disabling IRQ #293

and the machine never recovers.

Set every mapped interrupt up again from the restore_noirq callback,
before device interrupts are resumed: clear and disable it in the PMIC
as activation does, program its trigger type again and unmask it if the
kernel has it unmasked. Also clear whatever is still latched in the
arbiter for the peripherals owned by this EE.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on next-20261209.
- Link to v1: https://patch.msgid.link/20261026-b4-spmi-pmic-arb-restore-hibernation-v1-1-5f2438dc7813@oss.qualcomm.com
---
 drivers/spmi/spmi-pmic-arb.c | 62 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index a7293fbec729..3aa21d35253b 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -2165,12 +2165,74 @@ static const struct of_device_id spmi_pmic_arb_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, spmi_pmic_arb_match_table);
 
+/*
+ * After a power cycle and the boot kernel, the PMIC interrupt state no longer
+ * matches the restored kernel. Set the interrupt up again from scratch.
+ */
+static void qpnpint_restore_irq(struct spmi_pmic_arb_bus *bus, unsigned int virq)
+{
+	struct irq_data *d = irq_domain_get_irq_data(bus->domain, virq);
+	u32 type;
+
+	/* Already activated as far as the core is concerned, so redo it here */
+	qpnpint_irq_domain_activate(bus->domain, d, false);
+
+	type = irqd_get_trigger_type(d);
+	if (type != IRQ_TYPE_NONE)
+		irq_set_irq_type(virq, type);
+
+	/*
+	 * Follow the masked state only: when enabling an interrupt, the core
+	 * unmasks it only if it has marked it masked, so a lazily disabled
+	 * interrupt has to be left unmasked.
+	 */
+	if (!irqd_irq_masked(d))
+		qpnpint_irq_unmask(d);
+}
+
+static int spmi_pmic_arb_restore_noirq(struct device *dev)
+{
+	struct spmi_pmic_arb *pmic_arb = dev_get_drvdata(dev);
+	struct spmi_pmic_arb_bus *bus;
+	irq_hw_number_t hwirq;
+	unsigned int virq;
+	u16 apid, ppid;
+	int i, id;
+
+	for (i = 0; i < pmic_arb->buses_available; i++) {
+		bus = pmic_arb->buses[i];
+
+		for (apid = bus->min_apid; apid <= bus->max_apid; apid++) {
+			if (bus->apid_data[apid].irq_ee != pmic_arb->ee)
+				continue;
+
+			ppid = bus->apid_data[apid].ppid;
+			for (id = 0; id <= FIELD_MAX(HWIRQ_IRQID_MASK); id++) {
+				hwirq = spec_to_hwirq(ppid >> 8, ppid & 0xFF, id, apid);
+				virq = irq_find_mapping(bus->domain, hwirq);
+				if (virq)
+					qpnpint_restore_irq(bus, virq);
+			}
+
+			/* Drop whatever the arbiter still holds for this peripheral */
+			writel_relaxed(0xFF, pmic_arb->ver_ops->irq_clear(bus, apid));
+		}
+	}
+
+	return 0;
+}
+
+static const struct dev_pm_ops spmi_pmic_arb_pm_ops = {
+	.restore_noirq = pm_sleep_ptr(spmi_pmic_arb_restore_noirq),
+};
+
 static struct platform_driver spmi_pmic_arb_driver = {
 	.probe		= spmi_pmic_arb_probe,
 	.remove		= spmi_pmic_arb_remove,
 	.driver		= {
 		.name	= "spmi_pmic_arb",
 		.of_match_table = spmi_pmic_arb_match_table,
+		.pm	= pm_sleep_ptr(&spmi_pmic_arb_pm_ops),
 	},
 };
 module_platform_driver(spmi_pmic_arb_driver);

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-spmi-pmic-arb-restore-hibernation-807aa4641898

Best regards,
-- 

Abel

