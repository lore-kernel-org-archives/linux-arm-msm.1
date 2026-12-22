Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960059;
	b=emM283gt4qFAIGl+eKlyUlSg6Mf6+BA2V092aHiQPKF40AfRhETsHSjU/RBtLZjTeuwm
	 7vuj688dbuPFpDS/YnBQlpK3UUF765DnH0MVP9GeB3yLy/oSYQmL+6v87DeV7RICPxlRK
	 H3nLsQZjitrelHTMxW1ACTR396eGypsM75xPo5jOYIf4zMsHV1tDPcw1AgQtsUs8w4JZh
	 AMH9KNm9fwxSEQXXEX0oNs2nqzSqDTl1BtTNzcQV1IDnBKSFE1yCkLaPBcBPKr2LtP6eL
	 uFxfHJNt1EKlBGaIK2jCbzauVobt0YnfCn+/8v5f1Fxs6zGMqGEtO4WTI+FSlhGu18Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
	b=Vno37hKoyNVgdG789eiFRaR2KQ7GscA7tHuO3cOOrp/4gTeg59j6GDUAMnwBs+G+aUlZ
	 3gvYAEQQBBpVY17NehPgfHW8CmS8kEue0yd+wj50nVr3TSOhk3jBSEcfFJeYf/RLmCjff
	 A7xMfS/3HWhK6VC/KkvZdfZKTCp6/YcvgKRL8Z1VLqHB4JOhe9iEjWYSikE9/CUGGtztb
	 BN9XE47zGBOG5quHrwQiMM+DqnSG0me4Phk4q1wtL/atVBGpPqS3731qt5sImWM8Zxr3K
	 3ncVRGxOXgYoLJjX5iVlSy7G22M9QceBXq1HtUmMaw7Unj0C53D3jEc3U2Aj/eyAYyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGyfqoqd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d51z0+QD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4FD606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4FD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGyfqoqd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d51z0+QD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH5voZ132498
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=; b=OGyfqoqd2XLjOieB
	bcGeEHu0ZJbRlL8mbMXRet8VYAT9iAkOneOeR1Lb/arB2VV0841hTI5MMyP1O7qC
	OWx5lIZ5LCLAWfW8cBRe4QL8Q3eBFM1KRC8gO5tjyTXuNlc3ymDgwtDM739/xPBy
	U8T6TwnhAU8GwcB83IOaz+fuiCxOZSDcbTyGJgUzP+pFa+bR3Rrpl+96uKcx7MDN
	8g2142aA0POCREH6NGXJnqOPB3/JariPI63QjH8+K0q7QnyXdC0n2kBNlt7RGK3u
	Wi4N5wFAZama9UiQif4NFnT0V4tKReka/shOod2KVVXziA6okPEUNs9WZhfQ1yTV
	5lISjg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac823r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:20:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so1370217a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960058; x=1798564858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=d51z0+QDOuy0nAFvyaDqtJHfccxhq9kv7pJEN3U5FbtRZZAe+UEM2Mz8loOCgnxraT
         VcuPMBp5/G2IVPNj2VaNgRzGiIetiMPavksEDVFu6tYxFtrcEgCMN5NlEhSsxK+HygLI
         tdoSUHxWMJICcg9MOi1qQa53EYVYd/X9k72/RLAolVGrraW0SY0BQu2Go1UpApbavx1w
         XwRHFHI6ot6LC31oIOgt1YlfWUtMoSEFkUGMK96/XKQTAnNnc0AoCWkz8JUArVKxdZWN
         zH1WZz5glofd2u1jpzu6Tv4vQ3FuVO7wZYJjmV20u/8KWmdAmcvw91GXMFo65TGRa9xr
         L1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960058; x=1798564858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=e19J+b89xP3IEK9hQ3vrtJIbULUwttm8D3p7IKW8fVetlFaj/zMTbD41ARm/Sw1w6M
         Avqe8rRWnyW1+WMyCrmGO3U5FZVw8I5ElkF27D7lfvKd50vMILNf9TrE2tHy7xPbw0rH
         1haG60OkrSxJ/N/UB/XzPd8dDSmCMfyt5oW3egJD3VGEhS6LirB8pUeI4BUS+1MjqUQi
         JAy4jzJ05VQQuh+8Zez8s1UzfoBdBA30Gb4HVH7XgsqbnxLq3Hn/y7IVunQMQ8pVllpB
         o2hufkAQZilEdqU/aTKK/a/31ettiOiNbbVCc3axzLbwPcp04h678pH0BcsDmREB6Lp+
         F9eA==
X-Forwarded-Encrypted: i=1; AL+hErGL3B3akEVbBaMVHHG6+MUPo/xWqQjY/QfvQMJH6HcmkmFnjXH1pYt2YFtn2cLTKBoYs1LbRJPMOV5p7oVu@vger.kernel.org
X-Gm-Message-State: AB4q+uEflMOh7Kc4IyzPA18VEC0qYR6Fv++GxXUDjh9TaYDDvkvmlRuV
	QPAeT7cMll15N8TkajGc6HE9LwRDqLjo5BTygi+/w28wMbK8FKisNE43IdZes0y7zkwDwv5xRGl
	gnKV+T8ZnIdkqVNbbrdfV1D5g12xDoXXe2zSH9YrqOnUm2s2Jmy5G1BDbYazusx0JJtFb
X-Gm-Gg: AZFdTZeyTPL7Rkna7uZvkCF/S1h4brm8froC9wWzciODJyXnD9QUFIDbLb0GT+RCGNH
	28WFiccENJwo7Ufb18aiKm5ure/vLrgqPyiFOG+JTAOetvC+5QFZDZ2q2xodBB8yD6EkCvRTVJy
	aRxhlRNrkRx+5W7rTG9XYMfiOlZB/c5mkoGJSojkwB+RUe6p7q+dHIbu+JOYs2jsHFgGDK2TM5F
	/q+jmbscERn8H1drO3heunm8nQc9Fj8sD4GXm5v9Kg/ZdVKfpsK48JhxilXh0Un0kxr6yEt2s4+
	ghVdvlvXtSCk5h7lVfATw7Y32POpWpwxb6SF82+DBqMO8siSHi1Xbs+LNhJHvH8lD1l29TrT0xZ
	ssn6CyvRY6RGzLZ/iVwtDR2ArT1DhZlnjPYg7sZ/hcP6RV9F6FNXQB1UEdw9y4zpI+Kx9ZYbfNX
	wBtV8/fugHNMfiDw==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611665a91.67.1797960057496;
        Tue, 22 Dec 2026 09:20:57 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611617a91.67.1797960056946;
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:48 +0530
Subject: [PATCH RFC net-next v2 02/11] net: pcs: xpcs: make media
 capability tables optional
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-2-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2609;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=DInQwjmVVMjQnu3fYR9HkqTLUIHfs/4tUdsNIZ/1nUY=;
 b=KATOKLrvFIYwwXGqgUJ/0cI9H9amzN3l0k9NAG4HkywjDAvvgUf+/NqS93WUEgGDfIvKOgYnX
 heO58hXxlMFDWu7CZ2b/716GESUs0FILdGDNWGvXlGxUN6kDif+4GYR
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: f38q6vIWOgIzoS0ID95_KE1K8-aMZTf6
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ab17a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=W_hVwo6RvvueX7s0cYsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX1WQb62RQD8DG
 keGqkqKWEs+BXFiIYYiT711btAqiSbHEyUyC9gpg6KMQemzViIco6LCfPuQWSc15GKvn5duOuJ7
 5/nF6nLmAoWpLOSeA/CsOZ/IXkZ6WNBmEC/1m8jyJqRMtp104pCVz9Pz8bTPcuW8MX745bLCTvW
 +fbBWBmj1fkssXU43nYTiHEsrzdmpXCteCV3P2DUSnsOeQghZH9AniL656Y4WHZ8WBV7XxonmFf
 6bLFF+LAEBlEk6nBE2Ne3zuRywlctjzdxhNhAeVSYaRnsJni+9YdkJ7SoNPic1KgJkJqtcVCcNT
 XK+t5OZRplepcgGZ/bpbay2o1/pgSqSbnxVkPqgMvkSHxgey1UPyZtDlNME6c/ZwGkkKsoE5gDV
 hSAcONvTX0mC3gVBVpPjiP5gdz0D0Is3mskVaz7PP9EjMpEyDJCbGtPyxQBTeEfpjoUywFd/1OZ
 AikSyVShc23g8KxTFSg==
X-Proofpoint-ORIG-GUID: f38q6vIWOgIzoS0ID95_KE1K8-aMZTf6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfXzRuBAtXxeNVj
 JRSMfMZqveSKG8hFCfauTx0+MVjxOFxKSwrDQpRvoPG+WFPaQPErnwvga5ARLJ22EcuAL/Pg7gh
 ClIbNww7mFUqWupaesguZVO2SGRarcs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

A PCS on the host side of an external PHY has no visibility of, or
restriction on, the PHY's line-side media. Phylink already limits link
modes by the host interface and MAC capabilities after pcs_validate(),
so a media list in such an entry only encodes a particular board's PHY.
Allow compatibility entries to omit the supported media-mode array.

Terminate compatibility lookup and interface enumeration on
PHY_INTERFACE_MODE_NA instead of the supported pointer so an entry
without a media table remains discoverable. Return success from PCS
validation without changing the supplied mask when that table is absent.

Existing entries, where the XPCS faces the medium, retain their media
arrays, preserving validation and advertisement behavior.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I would love to have some feedback on this. As I understand it, the PCS
should not have to always add a media compatiblity list. Especially in
this case where its a MAC-side PCS and has no visibility of the
physical media used in the link to the external PHY.
---
 drivers/net/pcs/pcs-xpcs.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..34307fe689a7 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -173,7 +173,8 @@ xpcs_find_compat(struct dw_xpcs *xpcs, phy_interface_t interface)
 	if (!test_bit(interface, xpcs->pcs.supported_interfaces))
 		return NULL;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		if (compat->interface == interface)
 			return compat;
 
@@ -659,6 +660,12 @@ static int xpcs_validate(struct phylink_pcs *pcs, unsigned long *supported,
 	if (!compat)
 		return -EINVAL;
 
+	/* No additional PCS media restrictions; phylink applies the
+	 * interface and MAC capability limits.
+	 */
+	if (!compat->supported)
+		return 0;
+
 	/* Populate the supported link modes for this PHY interface type.
 	 * FIXME: what about the port modes and autoneg bit? This masks
 	 * all those away.
@@ -702,7 +709,8 @@ static void xpcs_get_interfaces(struct dw_xpcs *xpcs, unsigned long *interfaces)
 {
 	const struct dw_xpcs_compat *compat;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		__set_bit(compat->interface, interfaces);
 }
 

-- 
2.34.1

