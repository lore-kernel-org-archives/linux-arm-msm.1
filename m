Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258595;
	b=3SULdR4+wafjQykWzbVbP89i0wfgagKzZ4ZET1xCb8FdoaaxT2KQhHYz5trHHj44/Lww
	 b2i5XR5/D9umGXYfWar/S8HBywPnskeqamZBQxiHqHPEIeDbaI9HZS6zr5a2Q3xoDsN0M
	 yME/n7vQ5oQs0fTYRqBO2ROnu6E6pqCbLbsOtPqfhzMPCLy0zmtTSc0JLHf5UdAI17Mos
	 qLboz/Hj4K5yYAyaQ0kJ04ATKwBE1iXSEQ6HuTxfU61ZYTbYkrgBRotCNV/7IROULNuK5
	 jZJPLgn9meAQqvAyILQ5CVI8v/buyKZXXNavkF5/EeGfyM8IHfc/+c+LQ5WRQr+Ivtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
	b=EOWq9mnlCKhp9XxoWQgyjBTcC0XndyDGKcLQu5uzZGRnTNgRL6dW4ieikZ6dBcJS+iqR
	 wxFxoUvF+vAMihujn0dF7no0l8xFqLHMtJ/HTtAowE1v13GZJLTNs7RvFHfTJmuwZ42wq
	 U3HPHsuPqKlJahRqzrXbZkybUQlcog+Fmph9oR+UWtHR/l8kdEshxB32m24AsKmf4L331
	 U2COF6TdIVcZ6QBWuRLk880GzoqNPtvqT8vqQvV5+cFOqDyM6JJydQ1YczYRFyP5Y3CFE
	 ZsJAWSDSUGVp+/pCEAURR1fz3eJQK6pjUxzLhiogSSIvSVTgk2UYt1Hcp54UhsVTgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA34606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA34606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZlscDcE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZAzBsjM5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk7c11920297
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:29:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=; b=RZlscDcEmIFDoJXP
	vx5f9Oxbeebeb4BPu25iJUgexcJ37iWwXhYJimSlht3upCc5Uohhds5jpDCT7YhX
	TN5oxown+t06M+stUqQ8ujleAv2B78bw55C5cDboyuG4Fkv080EzRnpzqhf7RNXo
	8R8I9xdK4zKLvYXdlhvf9yz+tQoKDPg/2SYJNQkSaRp9EzOJMRpZiyzOSX77d/fH
	xxQkkHTb5swZSMAbKEl/DcD4ckEMcIeZsdsXr6YZ3Ow7t84WJt/2c+ZkEwlqQ6Br
	/ojNhN3ANCd7N4jI4XGKzRU+cgvfhp/BcjFJWdDAvaS9o7wp50nZTk7lDCQy2ZRM
	smcKOg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988xu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:29:54 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so2921636137.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258594; x=1797863394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=ZAzBsjM5yTmN143IJkMPqYwLe6CsLoIVlUaOZ719gAqbKf95JMBQ+P8H6UhRNO67X2
         JOL9ZNCWCmi3uOrwYpG2cKvpJvPviWO1f22eYdboGAvK0smlZyTEkw7HuLHi4lhLKEFb
         NkrrWjU6ykfPbN67SynuO6gtepZgcjIWkuJ/TO2O3CyAvgO91FTHgLwcJUl0Ox7dNpSy
         p1sI+xk7hv5t/5FmM+pDfz13hDHE/yNE9bGqUY1q7soM4CxHHSokWDIdZqbKbhhPXZh2
         E1OxXEn56YG196242E7sqNwPS/wMiKmfhSgpqXy8kQRxAfV15NhTP3NrYdSjrcNLF1rV
         SSiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258594; x=1797863394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3N5KXNXoqY1ltXIsPKUBzACFGQorYi9eCskl0swafeU=;
        b=NozenevJVR0ruw8Edy/l2o1eH913DTfYyzuNLfG5PVxK+4aOK/2otpzv02noCQEWzT
         NM2km0hZvb4DVvtAeNrJma0HRGQjtK89zEAbUPBPjhiuM5Z6m7QBQsQ5wvbEOxOoKu2r
         PWLjZYI2TVHGQFquZ7lWA3t3z49v95qSEfKjZjHtex3coqVdU1IZUywQO+ndeuu+Fjz/
         VwWdCRuUSktbwogjM1MYa+Px2AH8R5TaOCVBHp5zzO4r90JmxMIznYppnSC3E1YgkSnb
         1BqBT44L4pgf6pw/xWjF7psuHsH1M60CYoa3WxDD6+6negnBuywlOKwv6Qp0W7ZHU0rX
         /uvA==
X-Gm-Message-State: AB4q+uFZOyAp6L6BhJfrAoPBDBfm/evSQMI82eStxQGQCw2I5LMlzm1M
	qn/wY0u8bcLiZBINdlAcNa5YZmWvgeqbsvKgKgId549RmPyyJPXRLAvke9THQaye86ecoNmUgEQ
	Eyn1vCzCQsn4uQ0JuLRkuEC7+M/RLH/R2cjTCCy854c6YmMRbGWw7LedWg2cRZM1hUDd5
X-Gm-Gg: AZFdTZeocFsw8W5PMeTvdtmFnTENo//BjydTX2+dbg/m+W3dG69DU2o6xveAw4JPZFD
	FiEF8H8vHniX9FugZ8BDSqTOMUQ4y3GRaRg30yszNvtKJz0Oa/SkitXbm0H3Yu/LkfKLDD31cQU
	nj25uCRAvtrbfVUqokpdSJhG0jUI/bQRKLR4oorPk7Nbw7l8fQxvU1XaAfvWezIjOJd0G+mWwE8
	Mx8Xuc7c5zYVhYZza0hmWsk1enGYGRj37I036qqcC0OQMAxtcbCPkBm19kuapqQyveJ/YNx2Mcv
	TraVoKD7saj73Ik664dSK7s0y9SW1oVgOhfSMh3jNLPxKcGqO5w22A3+w41fUr2OhKimXJCoheg
	+gAcAEenEa+kpwEGXLeS0yVzkqwvhzE2IbubyUCZNwabUEo65gTSav8RxqImdnWLK3w+54L+eWk
	2+MkXJXv5lIs1L
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217050137.5.1797258593855;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
X-Received: by 2002:a05:6102:3913:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db8dc56b41mr3217042137.5.1797258593454;
        Mon, 14 Dec 2026 06:29:53 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:39 +0100
Subject: [PATCH v3 5/7] arm64: dts: qcom: add devicetree for the Seca Ride
 board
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
Message-Id: <20261214-seca-base-dts-v3-5-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=/hCkwb8s2/tgeSHDmBL7MEynlzCliVwqFzBMvx/ghcM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1WQq5aGBBg2EhkSDf/ougD9Hd3CNqe095M/
 HXXmJWCmaaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VgAKCRAFnS7L/zaE
 wxAkEAC5xlalIx7tSFu2VbCSdO68d4oupt+L/W0+O+AnaZUGU8MS0fVI0f2C1EV3KVSE2e4vfCf
 pFsox9SztLMe/kRiQxuAn6kyyDwlkuCiLvbAr2axgBf2e9pstc7bJ4PrSU1IU3YjneEefK9lxZ/
 E0VJ2Alpvz8/HtTPeEbPrMZW3rFIFuat2nhS35M4vIJodqpnZ2DjXH3psr5AXaI4U7yFbwaujAv
 NKZ1bI5SKKuQK1v6/p+Q+Aan0Bmk28XSVfa6Bkxv/3307szPTPGo5n/7jRCEIDdaQg3sUKg5xqt
 GbarT4pfESPoSBHaZZW653GJfCODmr8kIou87ZdQ4YhwyDrCcji7lhAZb8N15xzjrV56DaFDHuz
 cgPQX46wBnCOC86z+FGhwgTiRTC1sBVRty2otGCqI/cFJdjKb3InTv2QfkIaPoyAZL9DiKfKI9k
 0UtRbuLpyzg8JYA131hzIV8zsSdu/fJMJzlOzZdACXZlhiew0Je7MRE5e6QHtY+jzvqvR2tNuoD
 l7Qd1AqsUZZ/nJVdrGqBifnITBjqa7hBOT48fYNPLapXyIycz8TGafEZHrsEFumu6hI34QTQ1tZ
 HQaexCF6+2fIhbLNQd/QIsD77bkNolIZcAtIGOcX7YZ9Z6EKjnzROBxs6Ppgmwi1eLYpWbxiikJ
 TWsSyNdDpHAefow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ffd62 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=38vRfsrft_IH3SeDPnYA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: RW57z0JyrXmuX5nlNvpfNnHX4VthOTdq
X-Proofpoint-ORIG-GUID: RW57z0JyrXmuX5nlNvpfNnHX4VthOTdq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX8kefKmVEonRH
 O6SxYZv/UuRNeV88bjjchc4L25al1tQGjApqQE7YiEwO6/hKMSo3MHRlGWR3JoMb4ybm29XucBC
 1KxNHVGNcybWgcHQDyb+EGUZfgxLSbuJ2rUdtA/CIGGbsjrgJyNRx2JsiRuWDgpvdU7rGRf97EN
 oQjSejyMPXkE/ldfW/y9EjS7oIhGikEGSK3fQ3gGW0hyU6640iasg9ZDw7LD0shm6hyceAvs2o1
 irbTPCyPBVkFDR3tbEAA/Z5c7tEpno2hn3R3mgJWw2uJSeXQsHVw0HLGdMyPaYK+2RhwqrYBwxd
 fLaGOeRUT+5EMVw3hopiTcOtubaY8LAOIETVT9EhS6EwhYNqqDlH+7jD6b36XUdFfjGlUih/8hr
 opG9I8Li2q07NKPxNy8JNuGeT+aeQ5nvjic/ePxQ+OqImuVlkflWa/cPstW6/hgaIjHdVylRfam
 VXOg8FmylBUVJx6IrNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX3W8dbPaTtD6S
 mNT4flzs9oeceP+yAKHqlZLVA+/Y3SA31vzAVdnLmU9nWj9dlnpcfgGS5qvIqfEvCf1GFTS01if
 AkuqW/sTvNi/jsgOp0dkIfztCRrwp2M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add initial devicetree for the Seca Ride board, built on the Seca GearVM
variant. Configure UART15 as the primary console and enable I2C18, SPI16
and UFS storage.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile      |  1 +
 arch/arm64/boot/dts/qcom/seca-ride.dts | 69 ++++++++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..994b8464ec64c7c92ae11e2b59fad9b07ecd7f43 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -432,6 +432,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-huawei-matebook-e-2019.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-lenovo-yoga-c630.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm850-samsung-w737.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdx75-idp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= seca-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqm-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-cqs-evk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk.dtb
diff --git a/arch/arm64/boot/dts/qcom/seca-ride.dts b/arch/arm64/boot/dts/qcom/seca-ride.dts
new file mode 100644
index 0000000000000000000000000000000000000000..2a7d85a44d392c6969bd59d99f567c443e70cd3d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/seca-ride.dts
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+
+#include "seca-gearvm.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. Seca RIDE";
+	compatible = "qcom,sa8787p-ride", "qcom,seca";
+
+	aliases {
+		i2c18 = &i2c18;
+		serial0 = &uart15;
+		spi16 = &spi16;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	clocks {
+		xo-board-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <38400000>;
+			#clock-cells = <0>;
+		};
+
+		sleep_clk: sleep-clk {
+			compatible = "fixed-clock";
+			clock-frequency = <32000>;
+			#clock-cells = <0>;
+		};
+	};
+};
+
+&i2c18 {
+	status = "okay";
+};
+
+&scmi3 {
+	status = "okay";
+};
+
+&scmi9 {
+	status = "okay";
+};
+
+&scmi10 {
+	status = "okay";
+};
+
+&scmi11 {
+	status = "okay";
+};
+
+&spi16 {
+	status = "okay";
+};
+
+&uart15 {
+	status = "okay";
+};
+
+&ufs_mem_hc {
+	status = "okay";
+};

-- 
2.47.3

