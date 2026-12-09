Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816674;
	b=OeqrfXujauEZ6LAgsjPfBo2ibUXCcm4UkTEiocHKjojaQGbQuCquGhGJeT7gntfH2sVG
	 vTUpA4nDlgHlYDBUps+64FHjGO9MsAFNRcFxQ7NIf2ENmTo/EhvNijZvz5qxhWo/gsGqS
	 LLfRJTdlepB8JSSo86VvFQ1atQpuFjEUzaqyobJO1Vi+bUMPGF6gQbu6tMt0rAjgnps3V
	 /8Eo5zGXaBAa6YEUO0R8x3kjnANOTIxpL15XJsrDnuO84MkI8m6DLKYsPUD8KQLPbkccC
	 xFO+LkYrkFrjJw0+ohLVubbrlZCc0Oi8vVv1GkQEYJnfW92UudczUKH8n/Fepo/cT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
	b=mljLz17yhWS7ZHlG0x1RtvrO+mwp9K31DtasXZ0vqpaUSMKRSelBnQQ2KZkc+sk1HLzL
	 NeKloNyxQboJHuumngtjcuqa08s0C0GYlYBoNcCQ91US8TMnqUJdDZkGg0RLN0B+hBxJ+
	 eP+JSC61VKjBG2sT0M2mzoHn77Q3eW/kFE4e0+fRZQ1U5KQYk4biW3sMjJ6QXpardfFa8
	 /2a8yFq4uDCXaU/ajPkrx+7OGvfvBjlA3+xME6CesXq0JYmnKQbfO6Bi2/mnmr2iCRljt
	 TwOOuhlOx36i9OVX0dwORxT6cC/JKvYvQHJhID3heC5EMakaki3p+IcK2d4jgGpSaRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCH6FGxa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+6LjdVM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADDF606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADDF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCH6FGxa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+6LjdVM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlJO3088596
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=; b=eCH6FGxaHCRzALMG
	1kkd8E3Ff5vFFNbymjsiG1vHulwObd17eDKTvc2Vf8dzvHmyGDXtHmv22IwWGrj6
	oWjhkmfkLw3AJK5MIfR+fuK4dWk8/y1kS4VkP7905rBw/3epHjhRKucOpGeVoMhu
	5mwinCwWpoPVMoG5NsLDwdQ83aXpa3coWn5cOSd2UL/1kYNHv21m+ljVPBE/L4xz
	uoW+A9yHrTm/5PwRnZYk//jj/hmAGgLQXD18kC+xTf6NucB7IHbqwldxnMuEcc7z
	eDComi86jAtH2WA3YpMlnJSCixp7OZEEetn0AY8V+fWgSqQk5gdwcCoGNhR7Db5R
	V8p7rw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173s9j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:44:32 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f03bf163d9so197735e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816672; x=1797421472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=N+6LjdVMpOenliwVfreE7rae0zFlxe4h4z2oOgy//M3WR70Nma84jpZSZbo7ej2o5t
         rOsk/xBMwqMdCtLxnBbW987BITy7kLRVl5KW1p4OGYc7InMNDo024CG6MjkAqT/Kbo3r
         tygRRhDlMe4yI6o5RBdX8FrNWa6hnSoCTprFdsA6dNoz69QmlMXsDRiTOCEvMd4jo5id
         qTNzThY4IOjrREUWWR77pAirg4ZAXNXh1owgTYZuqnCHKaSKBrzpqPCOXZ7JrEp7rIWW
         B93zGDPPkchx+M5cAYtyDJ4kZGgsQlrtJ1ISH1Yal6RJIYGLelMlDU88iOqDxMsfvxdx
         c/2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816672; x=1797421472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=oVUKch7DCqO/PgCwC3WC182HRmUXMxDoczA57HcFQ581kECbgqSfF7Qq7JheNNLJcD
         12s/yZv+IAwl3xfB+KFL5VCnYH4dyFePHE9Vi5OHbh+IOC5vy68IPbIxNF6MC3bwqJuk
         i5pkonrNfGI/Fka/USMGVPq2JCEiZ5pPdBVwWJX57zXNomcCoUHMViAK/s9aK2sohPfx
         hLSm0zDcP/z3q6ARlo/Dodzs/th5vJ9sTZplSI+3GLZV/QzSxGmY6shACljpNpoIMVwL
         OiZGRwCsxv+iIrSKBPBhKXUOEPaTNZxVobOEvC/VihhAhORA/emPFLyeCZJTLEmsd6ZI
         gxLA==
X-Gm-Message-State: AB4q+uGrH29hZzRFEsoF0CwQsAA9l+S939DklsAzgMsL/2/IOdjr9v0m
	ZIXzZ1TSSpJ6vjav7p8B5hhiKPz3PIaUodv/Kq4+W99o6hetylTdt0CEEXd66A4RrbJmAxFZhG8
	M/VN1LfSbotFJZ4pi9N7fm5rkreYei6Xuzu4noiXbMs9/+NP90PquGLE0MvKTnWsMUlgH
X-Gm-Gg: AZFdTZdsacSzABbwO6gb2zd63VDKd33A1NBWK8+aqV08BBHojat9OGuNpkjp5ACBv7/
	tpeKB8X3msORRsq3F0ChtHGo2AiD8kKHZg7MpRRumEjcAMdG1gtOHXyTzb0KbcOrFKgqLx+9Hi5
	dZW+8FTjby2dZniMtR1AWpkOot1LlmHlde3t1MeXLxHKfZeZaddtQHePHTDXLrVoCrR1YXF5XnY
	xwLXKkIJWRESdtbfZEpAN7EMoAWgxopSEwDHwNhF4RfyoflO03yaMhIvxy34gGD10MnpYhftrFv
	INCfuRas7t/22sMWYoppA9b7fSCbVV5mCqfSav+l/PU9N/YSFZNlkBxYF44p0riG9kuga6X1V0g
	HkrAgwt7S83zSTPmYig7FXBu97Qi/6s6s+bpbaXWjQB9lTgnF0QIsIfg=
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591934137.6.1796816672088;
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591924137.6.1796816671382;
        Wed, 09 Dec 2026 03:44:31 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:20 +0200
Subject: [PATCH 1/3] phy: qcom: qmp-combo: Keep the PHY mode when changing
 the orientation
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
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-1-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2486;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hLeHApcqKuc0qSYcOD5fCH21bZ8qgR9QcfR6DVLcxjc=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8Y0/UAWxCEaGUQ8D/lt925/q0ipeUv9qGZT
 u1JaVwO+myJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GAAKCRAbX0TJAJUV
 Vv2ID/9HQHmP8F1MeS+2aXQHINpRwQJct6Ij1YyZsm0XrgkpSE9Yg6D3Rgpwoo3VtwnDDFX8u82
 MZREQjyNz8SSSwha2h7LaY36nAqGvTZA5eVN/m7RYgTq9f/R0btTSN0NQ6zOJRChD8bM5XpSmpO
 m8lth4VbcaUduELbx/BPqb7GotFFZC1bdwsoLhskpOix8n0DH/XCQ9d/Qx1VrcCBX3sBnNUrJ3M
 y78IKxcVKKs9/78dvpWb2BCSMUuUkn6+qSjIWh1rfXI3jreG3YGX7IXPfltRX+jI8u0sX2ZSrCh
 TTly50/IB8oCQsgtlydMQzUivSNUWX3rz7UT623+mHv/XMgGl+WRZEArGZSRpYordJlenKsxf+0
 s8nnCV7gMt2YwX6oh5T2pRignBtHO/nHy3BQCmPUeaR8nGsknVwOWu2GQu+IJ7HNCUVbEfF3GBR
 cPyOvyXjaw4SCOw4MyEAv00uVYS4hTtlBclPPe+oVgxi/cyY9tpty7z6pOzLE9Gw3Mn8cDYBFfE
 GARVrGTLY67mRUXJzix6IwcXAS4N3bhE1UlHsSGAXYoU5daLxwNHaCTc4OLqKBnYPNXvsQ6okY0
 o4kxYClXHzuuSc74yn2Kst/FAcZOzwd8WrPOgC+/c4UjyP0tVfnO+meE3EBudTCYth7ZKLG0BqR
 EsjgFFJI1mRJVsg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: TxhpfXlPL7XcSds3_HVimGdGN__9aGdR
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b193f20 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=EDml-Tf4yhR4D_yRPCwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX0/YPbv5e89di
 ov6SZERXc+ycaN4Hov5CHgKz31k0sam6IodQS+Ww3531fNLuhSd97qqlaT2tkIMfGe8PS8FOUrc
 rCfRX+c3SExvT/cDxQ54Nc9qvrZ3BqE=
X-Proofpoint-ORIG-GUID: TxhpfXlPL7XcSds3_HVimGdGN__9aGdR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxbXXduJohKFq
 +0SUSg0onbkZPnk9txcxhxeZTtSKEvr8ZiZVrvmMnEkpU0zIT+jjFR1YSNienObqaLxAyVqv/dx
 Epz2xZCJXlGc/FNBiBkaKNW8ZCQ5gpDNNyEp8kvsZvNXhA8d0Jv4FUuDVqgNvEez21CkmhOH1fS
 TTer4Jwu2VfDZ5zpXP8AMCDluzZcRzkTN0ZKT3lUqp+JhJ2UFNDQme7goZztCNvkW9025ipENyL
 aBgPqL0upf484+4P6zQsGnhRCshBXtTyTIFKV8EcFKrq3q51K/xASQHl7yo25womwxApWwVtKvg
 syUv2QKItwipsLE1GvBm5BZr6xXPVYdDiElEiTPzUPo9AQTy7Nj41Tg88Nzn6eta0CaFcD3eJP9
 F7OJURE6LOtU4APZKKNmkqJzzjk7oQzEF5fNFxyk8fyb3iYllTLFOVfkZELGIrjA8bK8ovSQZFs
 9KXQGQ7M4Yiz5HaE1aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

An orientation change reinitialises the QMPPHY and then powers the USB
PCS back on whenever USB is initialised, whatever the QMPPHY mode is.

In QMPPHY_MODE_DP_ONLY all four lanes carry DP and qmp_combo_com_init()
only enables DP mode in the DP_COM block, so the USB PCS does not come
up and the orientation change logs:

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

qmp_combo_reconfigure_phy() already does the same power down and power
up sequence for a mode switch, and gets this right: it leaves the USB
PCS alone in DP-only mode and only reinitialises the DP AUX in the modes
that have DP. Use it for an orientation change too, with the current
mode, instead of open-coding the sequence.

Like for a mode switch, the DP PHY is now powered down before the common
block is taken down.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..8b4dbc4ff1dd 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5081,7 +5081,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5095,17 +5094,12 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	/*
+	 * Reprogram the PHY in its current mode, so that the USB PCS is not
+	 * brought up while all the lanes are routed to DP.
+	 */
+	if (qmp->init_count)
+		qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }

-- 
2.54.0

