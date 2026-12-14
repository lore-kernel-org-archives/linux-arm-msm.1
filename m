Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263063;
	b=bI1Y0dSuFbopOkU7JxM0rjrXWPzeBZx179mYsR6l9rd01S/NHrylL0B2ysOJ8t+uTdwC
	 +a+aI2bJDauvToqmOyv/gzvyb91pNJLBVTaNK6bUcxUqrX3GBPxbzn8ETY9+PU/fzkJPL
	 7VDxluUaPp+ft0K1LPO+ypGJNp/Wvr9MPuxvdjGGLDVC+vqXVSlLCHMJuspG+Ec/9ORR/
	 VILNRGq8WRfEM5QTlUcDUqTMcFVUb3HjvLa/MZhQnY50kUfFV2wXWIG/mrwESIAnI7Jsi
	 JrO+KayAAD6xgB2VH2vVFnj9o5jExoJCouTED1VVmbwvsSMj9lEkpHdJYxnx3TJiEJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263063;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
	b=u04QyUQM9QhiRKZUrJQ5lbXKS6E+NgQARn5Qd6KvYP7jrzu9HunzTtCVY7Yps8kiG275
	 jn2GvIK9JjyKnVr1zRUi3jD3oJxMUAZEzJSQHTKgasJvR/ajDj3Qls+HsrzxU1as47gdT
	 WGPzyruKwSvCZu6q8/ohCslw/QQUEbj33CXg5n+O6oeewO4jwxJ/YgiuYSnOqxFrFj2Za
	 JYGMn16xzDUycGa9UXm5CdUBnWDxNo054teNmg3A5uPFX/zYOAZXtga6x8EH86rAbZpW0
	 Gqv7pg5RQOg2OoKl7QSkYQPGKuAHCtsyFXqtDoqWTQZCkfA8tz46CsB0wgKu+XfVi+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/izVQYE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K6glmcO/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3710606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3710606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/izVQYE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6glmcO/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjqs92324210
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=; b=V/izVQYEeEwctE93
	1eYfSefYobR/rP10N2OzK82uqL5C8ETtQNB3U01LmMsCiItOjCq6XeloH7icVAl7
	BwiudL0cYavRlg/XvauHDi6h+LhDgdrZmnBJ47QZAneiyr4+O7AI5xj0PhvuqauN
	+z313gXslnii05fMZ7twwm9xgszqdofGq8wuHfIVDcplcE2GrXwQaAGgoYeXNwQj
	AwM0FVTTaq+pogcBeTJIYlHYW1WLRRyvix5NvdTTXIZnsxDBwukj2G0tXQQMSWXM
	7GBNrhhNjyMPznE2fwC/dLqWZZvcp8XQf5m7z5LRQoCxQo/mw5lHXqVBwle/iZfb
	ZeHATA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw1s8n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 15:44:22 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso2447751cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 07:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263061; x=1797867861; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=K6glmcO/CN0C/BVdpsAEQDcoR0uT1nmccAHBldUHmXVP3GT61BEXWsS54ikI41qN/C
         KuJhq4TvidBTXHiMbUDwhJpC+VVTROkWKsDJ5qpT8OpDrLTvt7pZ/bygjjh20KC4hqBC
         uciCJZLw6lZc3udMTctHbJyLMeKmoO4XXTyOtczOyXkd3ev4JmjZ+F8GHgJ+S3B62NTy
         vW5rkMiYVadt8PV5m+rZLqUSzbfZueK/wwH9hDjGygEHEEL03BwPnqcAsbhr5R9l4WU0
         rm7B/KzB9WrfuAfLj08crFMn46NNeXRICgmg+Qyd7z5JhrrkShzUAA50RHdrhYwZ6ZAh
         NGmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263061; x=1797867861;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y2WELkUpcI/ywXKm2aHy68NQHrWNCMI7DwfTQXSnf7A=;
        b=0bfL1tywgHV26uIBM/AVFH1vtMyOqDExjsT2Rnf1laRTfx2jYN0hQEPl1xLbL6M/tG
         xE26vCU4BfSAy1SHBxmWgde29Qb+tHb1pGbACB+LsRXxfM01YffQuo4KNuxz7RfPZXvw
         milxbxpK7cU4ayk7h6Cc8uo+XogDhJ36eFDbVTry4/Mi3N1AHfAU73FDkXWRVQzm+cEO
         mSU3H8fxBHi0+EfITkOHChMuf1ddk1HFsE0NqkXrcSbw1qBq3st7YejFBqaQvsgXyK8J
         EYoMPiBafftR8E3fo3hQDhrWBkZyGJX1/bcv1Y1b/b/OwDBUZpGvia6Lj6XafOiOeRQ7
         YsOQ==
X-Gm-Message-State: APuU4Z/TgDcoCTEwDAStQ5sKe7z7kjn2MkkH5m30ofyCn+fLJ0VlB1sH
	bpd1DnHoYIrPHOlH1JrJDsD0oWqVHmpWXih/JyS7psZMaA8wog9rFjB+1SqRTRQOBNKpfCjc2YY
	kuQIHvF250Sh0lZn1PmiHe1+sxO5QCUhJC7UvUni+6UKd6KHGptfBtReH+YWWB84i6Ykb
X-Gm-Gg: AZFdTZeUHIrXwHtVoQVu+H2TbzrZGRUimnzPRsYgT3BM9ByGul4RJ9d1OvbzQZlHxm/
	KVPRSQPobBJ/bxfvaPhj605fAdstqqeNnu3FL2Dzoz9VNCysTgKspwCKK3TZ4S6KBqFrIH9UpRK
	hgoYtZ9wxk1Jv8XPI5RdBiygD728icUGZLmIcMpsZOlupuBfJ/t19Bxu2HtQAkgF5WYZsgWHUo2
	OR4XiMD+qbvIaJWeBpdOktMl25VeQDFXPdS/3Z6U+OnGfmEPku5uhAF5iWDx5WC5aHUGtaA1L2T
	aF2E1nrSM0gZYSR0ACmzYGuPB/aE0jKc+GxRn554Vf6Jcv1S9wEMa6QFZ9+EchWlMnC6CITQnH+
	jsZ3KjWZOFMOEk1lKhNkbhw2dg+vaum5+17/CWpXdh/tKI0ZtDTJMacNyxih+PbGTM00J8cZMgt
	OZzF82VBTG5IX9HNvJmur5LzL84zNgdMqKEUqPZNVj5/xb9MwEkXn6Yme0vgWhH2uTvDxll0wVv
	A==
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781891cf.43.1797263061106;
        Mon, 14 Dec 2026 07:44:21 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:536:18c0:ab9c with SMTP id d75a77b69052e-5602c205791mr6781381cf.43.1797263060616;
        Mon, 14 Dec 2026 07:44:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:14 +0100
Subject: [PATCH 1/2] dt-bindings: phy: qcom,snps-eusb2-phy: document the
 Seca eUSB2 PHY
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
Message-Id: <20261214-seca-usb-phy-v1-1-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1523;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qJ0ULc4ipSW3JqWnepccOBbEFZDWxVLr4imoxlilxoo=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QVaCFrRcsFDlNInsw6TAzFAH/LDtobDSF/
 CgmFsjfhjiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/kRD/4muA/I1sP9t2WVirpry6JM0ZiHXxFZg/ejh9nn7si7ujMpnxYHenFo+sJjqO3YaGCBsQY
 SXOB0ScYXoDG6g5fi83CCKdD7f9+V9RjczL5QlCwygK8+gbb1J6vRA8ef8eEG3sJYJsjlEJIHi4
 sbG8AwzS15CO1Vi8H9aTabU3irDrZTi6IK5MQdIAp/InyxaRQ7hQf7pMEQvQEmtiQgwCfwSjyit
 p6YOG20bj/sxg9JQASS4cNRCnp4taa0aNrc9U3UNITHbC72OcbrJ7IqHzA7XWbXG9HG96BOXb86
 lsxWwlMgs9Ppqe6h7dzEgPXJqfpKGwupMTZ666o5XAfMPkmmn9uR7KfzJU5a+SoNUAAcKz7wDxG
 P1iil+zwKPNPIvCOOiDygGjleo//Ikom9/Zj0QvaSPH+Fph3cBbcCA5UlAaes8nUEZgMdFCQqWq
 644B79s4pD5wl5VsdygYA4ov9NKPOuZP2D7Ss+PtRR8etcTaLmOH+gzt+mWZ+7RpSGvpZDPXN+Z
 vkKvpiMj0C4rajNC+si5zd5eEErkkXQGC1ky5gyEG7WwNGTXCWxdzPzda1kcKdOeOee5TZBUmK/
 kDRG4brrcTBN/kCDeGDmCcNWPiAtw5507Q66r68DrM80KB+ZOiIwE8DRG5zGzWltMTJmjOiP2NO
 NyYStR5QL3lGc2w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: zQSOhIIw7s57xjCm-SKog94iD_lqM_-Y
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b200ed6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=QVTCv0efmJ1lPhStAVQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: zQSOhIIw7s57xjCm-SKog94iD_lqM_-Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXy+j4TLh/Gfoq
 bsRUQR0Y5hlqwZj8ynFTyt5PVJcJI9DztON7Z2BkMOUFXC4+v20ZJOkAXPR7t25A+4ETh/LwHRt
 QHt+BZgxZv14ZZbLm64JHZ3mf01s8d8G06j4ffh+F43fv3yw1wt+gPfiMGe9Lc8F9l010fClHiX
 7vORGc8pq1zeSSGIDPUwni7w854URefJ0br1lm+wS/MDzeUTW+KR5MOUblynD6652AQZz1o5+mq
 hNZtrkRQNz+1bblCkAqvOxHMjLGSIrQAzz4oIXxs1DhJRJRF90Zrzza2PitJOXUlcJv5Nvi3Kwa
 anQommqwTU52UG71op9wsQrpIuvxoLH3ASTk81ZM3PNXW6LbPRRjij/9jQDdXsyyzpSrgXSPkX4
 qKAhRYHwbEKVYFWC015mV3RaklPMI4En570N1Ecb7g2F62XJ8ItC32CWGTUNsZCgqKLe9MqTmlC
 DdRywrVSSNOyg/+d04w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX45QcXwvXZ2pg
 d097plHR3g3Sksi/h+wFFf+jPGK9ni55KCu5hdsrP5NI8AsYJ3rZVDvQks+6wlY/ndouvtywtmr
 L7NXUYr0Ldez1UBxuPKPOu0ULgU3+Lc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Document the eUSB2 PHY on Seca. It's compatible with the one on SM8550.

Like on Nord, Seca has three eUSB2 PHYs but only two QUSB2PHY block
resets: the HS-only USB20 tile is reset through the controller's own
USB20_PRIM_BCR, so its PHY has no reset to describe.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
index 931cd0e7d297ec06ae0a1b8e7189d669072b661e..9a028dcc15b8e7a2a1c910d3d8d2076702ef9b66 100644
--- a/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml
@@ -22,6 +22,7 @@ properties:
               - qcom,nord-snps-eusb2-phy
               - qcom,sar2130p-snps-eusb2-phy
               - qcom,sdx75-snps-eusb2-phy
+              - qcom,seca-snps-eusb2-phy
               - qcom,sm8650-snps-eusb2-phy
               - qcom,x1e80100-snps-eusb2-phy
           - const: qcom,sm8550-snps-eusb2-phy
@@ -72,7 +73,9 @@ allOf:
         properties:
           compatible:
             contains:
-              const: qcom,nord-snps-eusb2-phy
+              enum:
+                - qcom,nord-snps-eusb2-phy
+                - qcom,seca-snps-eusb2-phy
     then:
       required:
         - resets

-- 
2.47.3

