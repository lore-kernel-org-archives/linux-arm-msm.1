Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199310;
	b=1vBAsTAF+NlHyS38WKnR3J7t7XhG59QJsnM3vIf22pngEIUf5UBjiyZfKzM3WunoVZ8l
	 jfVpyB4dNgYNSmuyVO/ACN7B3dALLa0RJSWk2PYqR4SZiyxCxsC77ejFJ3UdPQnxRr73B
	 sL4Cilww303lzmTSp5j8qcevO0o+//3J0r22xgMggLYnDKyPYzzRfohbR32CyIXiC+j6C
	 KmQbnPFv/GBoEgPFgBu0E8q+9uKcOM6nUcLe8Ekh93GK2uFBM7m8phVoruNgNdAlGVOEx
	 KRWxVDnoLKWxf2fIRAi9elCXSMaHk6wt7kEZiWdy9xS+mwSvLtvtSiqK09x0jtICxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
	b=TRhSj3WD3AT6dAgLzOwfZk2UQpXGUEzsSdhMi/wn+OaUa1dCQxwdcEbKj1jqe93qWBht
	 dOSV5XJrpz98VxCl3nQD8Yw1t4P7rVaRDJZgCjUPNrsRVyrzHOMIzdzh1He9Tu136nEhN
	 Fu++2EDnAeE3pm81MdEhYwja+xjD3tS0edlv4CsU6F0ZmSUfaE1CB7U4AcT+pn1KSM+Ou
	 DG96u2zw7j8GDVl35LafXvsUqXqEKZk4S2fikI1ajjxo5XIJH+0O0sYqDQHpq779TePrU
	 xTiRCGX8mXc2t+Wp1nmBixvK9jkFsPYYqa7kvzb9VCnFjpygksuNQtDM0qgk3TD28Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BB7606A6A3
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BB7606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6Dyu7ZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU+uvuEq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p3dP3576186
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:15:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=73VLbFrFB4O6RDgAH5B6wM
	azlrn+OcvjNvoR+iKCSWw=; b=d6Dyu7ZUR+m/nYgEmDkcK8PtT1SVvK/9MxOUsY
	VHJqzZCizCpzhEaVMLuInLR5ccUnAhiSOZ2cbRQ841Gxo0LSfWLMZjmvzffoiYmn
	LKauu77s1Mji55LZcl2dIs04tLb0HgF+MtteCNbj2lLkcfq+44G5BJ/pCeJ2x4gn
	vCHfR9VUlS5keZ07nQQCpdz7L1LiIP13IC+nDynzx8jmlnE3aWDZEtG4SX0WYhwQ
	BvqQB3LLdRKGTK9ygM8T83xLNs64Gg6H12DY6WkegNcmYvpRNEPxyRChlpMo6U37
	4J77XDeRabtViWzYSHN9VAMEOiGoEnvHpaTxIIOtvDz0ZRgQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2vpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:15:08 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386df943355so4471600eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199308; x=1796804108; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=RU+uvuEqAF0YcmoeKVi3TBQOhxGs2zkuQR5n4Nh8DbtlFN2TIgqmNpicPXgJmf5NgM
         311mQupDq4K4lcoo3DXm3gRQNcNS2f+N6JcKYh5Oku+v8Bq1bADPXr6Pzo60TNni0V8z
         lff6/SXTCQkJx00k4OEsxF6Wux7O4QHPY2GmgwK2dmuasfI0ESC0uuPIlN3Fzlr8YimG
         36gCNerDAgQ1e2hP/+fUUGDmn3zbC/JOMqraIGJ47jB6iuDAzZlE3srSjgvJBP4edjkC
         OROfBryyHdISRlnkZ3wZLLW3jm3sU33WwJacazDSaAqbdOZGIxZ1OXnStr19BSLk6T7v
         FefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199308; x=1796804108;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=73VLbFrFB4O6RDgAH5B6wMazlrn+OcvjNvoR+iKCSWw=;
        b=mrH+KxjBc0zs8TRQDANgxIWOFLQa4RRr7n8/lpnKLAGzxgNPIJsjxvMyV3WGUqmhHs
         mGDI9qSB5XuqbZd3/Y9vtTxl+anUiV25GveLekHRjnNfJK2+61q6EHigtnWV3opIIqdh
         4020z5ZBtChh2JPfh7Mg4nEnj54E/9nEBotqIMClwGqHcuShkdSAG18ej2hW4FlPUzJW
         iGzJOPqlCEL+lTpDnPQEjyZek92t6peNb+eEsSQe9LraYRNL3p7t3LqI/z/9qIX8A3sZ
         PqjzoqJuN7G6S/XthG9h/lpZUpRTy77Rwisky9SDqUcoqQhwsz6TNNcaTPZwJd2Rb8rx
         Rf/A==
X-Forwarded-Encrypted: i=1; AL+hErEQKNZDsge/X2fX1q6jq02/39iGd+ZVewEHKNln63kmpA5+cU3Lue391qsebp4Z78EhV2XoTbNt4YwaZK0z@vger.kernel.org
X-Gm-Message-State: APuU4Z8GxYYslhQZCE7X7kuwOkSDX9V1aqqKW+KM4zEG18wra6qme1Js
	uG17BvViBesAJiXFbEuYLqdMnBKtIZWkaGjmpt6gtvvSKcdyotCGayPb8X3c9iWE5PlCcZmiqy5
	oqZ1naAbkyfhIogC+UBcWeENwApMbFQUKnIfUqxcjA3oFwEOLsJxI+uDjoGqLzrDzTM3g
X-Gm-Gg: AZFdTZdMHQ6c02CFZ+AlBY1SW+TkD5AO5zRCjZGJ8g7doNhnKXxWIvfHqY5kLK8sKIP
	7Sbmal0N20Bc5N5jwd9rUD54VxinfOEWvEKIauqYXUGY4yIJVxhkGRC7+0UChas9oM10oCWN9hI
	BGgfSAqrs5LkphayTYYsxiXgN65742znhZwOIMrZDs+VLirW4r4/3epOytd87qP5zc49AhWKwZ/
	gDFynZdsqlK4/LslEzH6zvgd+k4upoJXQdW3rjsffgbJ4CkHmxVB5VymIqO7+yHWRl27p6liqKi
	owtcpNXOVemVmBVlRKNS1+ZEvH47bqGv961xC46SveHarwRUGhiCWWIozuAkrq27FqyjQZs3j/w
	0p8e7DOz1Bh5Cmv0yWfkJC+0T3qh7MUuncy3/F6zaNO5SIYcq6xpNfEFD0ra65vMszq2OOv/182
	t6Qt5wWx0Ofg==
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036996c88.4.1796199307714;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
X-Received: by 2002:a05:701b:4583:20b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b55247f0e4mr36036968c88.4.1796199307204;
        Wed, 02 Dec 2026 00:15:07 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:06 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Subject: [PATCH v2 0/3] ufs-qcom: Add specified gear support for multi gear
 scaling
Date: Wed, 02 Dec 2026 13:44:57 +0530
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIHTD2sC/yXNwQrCMAyA4VcZORvIogzxVcRD22U1snXarEMYe
 3erHr/L/29gklUMLs0GWVY1nVMFHxoId5eioPbVwMRdy9SiP2EZDF9hnnAq46IYxWW04EZNEY8
 kdOaenPgOauSZZdD3b3C9/W3FPyQs3yrs+wff6qksggAAAA==
X-Change-ID: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Ziqi Chen <ziqi.chen@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fd38c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=WlcqR77dd5VvDQ4quV0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: aJxeMZERhRCc7i45L4LyVkYKj1NFoC4p
X-Proofpoint-ORIG-GUID: aJxeMZERhRCc7i45L4LyVkYKj1NFoC4p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX3zcOSIOGyA0W
 G1g86jZyupmqZ/y3IXU2AALlQjYAZoUyCZR2Vespkwo91vSnRyZDnOdg3TKvQunTIBbG+2ZPPtC
 PYF1ZjqCk/95YgiMt0cduA60QlX+7YE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX1+CkeoL9vIHY
 L+JXq4W3fXbSIe2mYMnuo1sysEApRuQNNGCFiGIWQgktxma3zbQ9hjlPQOn9IrJHv/6/kfz2Q6/
 kiiFQqdHD/CySZmCGSeEftzZ0kL7Tx+liLOLPSZ9MwlRJf8PGQAKsZUFJJoyn19FeuUOeAOUgxn
 L6MecCR3Ddj4GRTotMxoTUzKUWQ24aJTYqJ1CVJCgLabr7VnTxpSRZHo+qjskPTMypUVrY5J5Pt
 2LTqS6LTAW9NUd0ThiSThLnrq9Lq6zy0LGSqbgzRfAQfUQvNcLuF4pTyKb7OjUW/28MpFW1S9ze
 dfCbtBD+WMrsp4RBZjNFSpNT3wsNiErDgGa7DzvDuY3SvqhFWUuGR+NnIINu981tyPAcyb1YwHZ
 XQH0gZ/DjGqHZX4CD66rb0qC/ZeS/z9ThaceHD4qRuiV+6wrQQAnV0GBqWZtesFQNEM3tQk1hU9
 hnPF891HHOeQiGyzrWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1011 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

This patch series adds support for configuring UFS gear speeds on a
per-OPP frequency basis for Qualcomm UFS host controllers, enabling
more flexible multi-gear scaling.

On certain Qualcomm platforms, the UFS clock frequency and gear speed
do not have a strict one-to-one mapping. To handle this, the first patch
introduces a device tree based configuration mechanism using the
"opp-level" property within the OPP table. This allows each supported
operating frequency to be explicitly associated with a specific HS gear
speed. When this property is absent, the driver gracefully falls back to
the existing default frequency-to-gear lookup table.

The second patch applies this configuration to the Hamoa platform,
assigning the appropriate HS gear levels (G1, G3, G5) to the
corresponding OPP frequency entries in the device tree.

The third patch applies this configuration to the Talos platform,
assigning the appropriate HS gear levels (G1, G1, G3) to the
corresponding OPP frequency entries in the device tree.

Changes in V2:
- Retained Reviewed-by tag from Mani on hamoa.dtsi
- Drop __func__ from dev_err() [Mani]
- Fix variable declaration order to preserve Xmas order [Mani]
- Fix opp-level validation to check OPP_LEVEL_UNSET 
  explicitly [sashiko-bot]
- Add Talos DT opp-level entries

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
Giri Prasad Goriparthi (3):
      scsi: ufs: ufs-qcom: Add specified gear support for multi gear scaling
      arm64: dts: qcom: hamoa: Add opp-level for UFS gear speed
      arm64: dts: qcom: talos: Add opp-level for UFS gear speed

 arch/arm64/boot/dts/qcom/hamoa.dtsi |  3 +++
 arch/arm64/boot/dts/qcom/talos.dtsi |  3 +++
 drivers/ufs/host/ufs-qcom.c         | 24 ++++++++++++++++++++++--
 3 files changed, 28 insertions(+), 2 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261201-b4-ufs-qcom-multi-gear-scaling-30e082d0aeb6

Best regards,
--  
Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>

