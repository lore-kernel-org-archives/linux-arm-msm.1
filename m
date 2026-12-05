Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509575;
	b=uP8ITa7D5Ed3m2jEkjfOlB/r6Ksysf9f5BYkzHwiGGkyv76Khr5OW+R7lQQhJOy3flRL
	 pNIBcLe2SizrftbUoa0SAgRg5kuBZw47Hbi7dppEEtVT1S/Nb8ZJyoo9hChYwsd+vpJCj
	 kFrYpeKgqhTbJ6F7ZHYQSfKjnNTktUEbMwp6BBBQeYSdGPIrFun7IQNWAQ8dhlvgz4fkL
	 L19Oat1R3nxHAvJ/eqcJUWtcSx6zTwZD067vakRrcnJzoZTWFJZkBD3YcFCpBlK96xzP0
	 49P6dsQKU0CnI6C8UwD6F3So6FZisdSk8Q1cfmwGd3AcyLaajA4DN2nuxMASoZb3SYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
	b=XU5B1jvalw8cOusV7rMHQIAUYaLGtdOa347+GKp1ME1GI3h5LPLPjf6hBnT/IvZUVQ7S
	 Gti+hJ5NyNu+5gWTfj1Suw43Ac3kqvrseGtNNm0ngbAJtoR5EPaV9zyRBaqzNRlIWqDXB
	 wZmH5vef4TEHiiVHZSJMM0xaTh/hysbQEqEhZTiSxWHzTh535cXpKF3+7FOAHLDzn1vay
	 h0XLQ4cBpbzhSJPlEoix5bcwgbvblDgADQrgoMSD0w3SiqggGXUJTJVs4/ylZwF5WSqcS
	 cPgNPpzjBvlLfhh+Z/Pve7QhHcE83ClkWfkHGIxnNDvBox3DSTMH1oZKWmYc5eAUv8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3+WWGKC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZAT0nc5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68488606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68488606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i3+WWGKC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SZAT0nc5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6FBf759870
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 22:26:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HMvTZ383UAPg8nwnTM3+9B
	4/RCN+6ia3xKrASYhZlAA=; b=i3+WWGKCzqAxSUbkG/2irI9QOmnpMfovpXs7zU
	UwnbDHEa0CEUlZHpu+cehLRhfRHQPwNXZEM+eGXqQx8KqWuJPJKlU/uF4TyLp5kA
	N627yeBIJT3CdMwEt0MLXnQD+4ygEW3GHqPguclxXfA0gtiqLuew3Ye6NVCPjviQ
	UuaLbHdU+eTSfPxZN7gmzB8OCYcLajEXKDmciKZs63/bgUDF0UxysyfMh11hpD2s
	IGvGfyGdY9zB1o8anKkvR94HXjgvK/AyQmcZSx8FOZDaGhkTH8WEP8IbEq/69tMi
	BhVRh62B8Gbnm8EjDpUVdoj2jOCVyA0nFskttTcXNjtrtihw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvt87b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 22:26:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94975041698so746939685a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796509573; x=1797114373; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
        b=SZAT0nc5EHL4glW3MtkDN+G0SvvE0DvKldf5hRzur6PGsEqaG1nMM3kFiBgYPcA47S
         sYdz4ZZZVAGzhwbCFuuAdgmV94kpE0TNKF1XSFdS5qe2Hrag1vmAQ/pF76Kll5QMB+Ds
         408QFCqRhdkoeUJh8HoSi583QyBx/v6FEypJ1YL1ox5OUTdAvVLPPO8hg+QPCrogPwLy
         7M4z4IPDaPLAfJAHbPm9GWl4/dauKDVf4h6y62bkLjrtetbw+Gv1qLIKFiiQS9zKyopL
         f71T6d+qdfRvweGhXDU575Nw56sMVZVH+OdnSR12o12TJE2rgEAVSIY+tjVXh4fIQg53
         LmHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509573; x=1797114373;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HMvTZ383UAPg8nwnTM3+9B4/RCN+6ia3xKrASYhZlAA=;
        b=KYqd67XKIP+XoFka/ulhkLUSZxn75bzwz7BYQ6adwIoHXF8KPHQcDxy2qYnFmJAuw/
         Sn0S4uyJZexrPyCFeE8JxzAS3ZQJULFVycGeatTzRlBlkNhRSsvTApD9pzJpNDP4d2q6
         1oVy3WCo8KAr8hZS7u8RrB6QJHmws0rQ32+4Ty9bjKGr5CTP7vcCLAPoHddOZntz/5OJ
         YKRYJx6Dcqq/bhlLu4TT7+KC8j8Ez/uJm66SEjZ1hxSaov3G8TSWUGM5h/8ad8vbpM4x
         IHp9hUWZCvcreMDZlMQQQPUeB/OiOoT19q8V5p2QeVxcMavIqLEebsoFhKWmjRdVCB6F
         0OfQ==
X-Forwarded-Encrypted: i=1; AL+hErESTLHAtsocTXnkzYPj+tytj0a0vcYtCmB9CY8qV9yFTeWLSMsjC7botWa5kXx2/dTzUoaL3ZjQVZv1hc38@vger.kernel.org
X-Gm-Message-State: APuU4Z9boZFA/YqOBaurGX24ehF36hloHBACi039AxHVpnLB0hnA405R
	m1unTProvCAjHCbQL9u4F0633CL8O7vPS80kFFD7gI2MotXIZT+Al+MgR7FPLk15CbFXW9hHlvK
	wUPObQoWgZp/CTxeoIRwPL1NJfoSprz9v63xZslnVYU411qT4hkMgSFz/Uf3sDEI0OTfo
X-Gm-Gg: AZFdTZdrBMd6NGUuRwcYWgELuIYy0eZAbvxaDTQH5prm2tNBuC17Q7HwyCug4I89XeW
	3lGF77BNsZTu0zULnnHmqssA5B7frg7P64C4zPdF/+PF5fdb6rKmL35JBN/HapAe05inYQ7lqDY
	Mz5Zw20Dr7Jw9akY3jwAUuH1D8rChaKfXqjQiGRzvKH+GU0mgYPDLOeJQ+Ybkv8YPBRA7vq10PU
	89XONzBmwb+J7iwS7+acY/TvpiChWiwVP//n7fknNjMYY8dqU4ZwedaUYHzOrbOb+ysTTchVz0f
	e7J5ClCoxw5owt7kqbPefgv1LcNlx0mYdAI9OvJfPzJefUatezzYrREf1bUTwBgmGihtrckOhsk
	NuRWXm1EHYhtocoJgb6kD3JtvMUZaYIRZrHtKk+b36w64ysMxOlaTfkI=
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr1536448585a.41.1796509573473;
        Sat, 05 Dec 2026 14:26:13 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr1536444985a.41.1796509572844;
        Sat, 05 Dec 2026 14:26:12 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm440147035e9.11.2026.12.05.14.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:26:12 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH 0/2] soc: qcom: mdt_loader: Fix integer overflows in
 segment bounds checks
Date: Sun, 06 Dec 2026 00:26:06 +0200
Message-Id: <20261206-mdt-loader-overflow-v1-0-9bf8e7781247@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgNpUUGvIg7FphpQK6moIN7d4
 viG/x9IrMIJuuIB5VOSxC3DlAWMs9smRvHZYMk2xlKNqz9wic6zYjxZwxIvDI6oDaNpqDKQy10
 5yP1f++F9P8kyz/ZlAAAA
X-Change-ID: 20261205-mdt-loader-overflow-fa009fc16041
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andy Gross <agross@kernel.org>,
        Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1224;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=cvm1K+irqHkx8zNXU0lX+ZKUyVnw8WUZR65SKKSiozQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFI+A9G6DWPoEYz6M/ZOaDeD6jD3/uSWyeJzcZ
 uzxS43Cu+KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxSPgAAKCRAbX0TJAJUV
 VvlHEACaDZo21addEa73YqrwD4QerbToBVBHgYv+r0Kgogy9driXWdTZrTgRlDgIBWcq6qIT5gz
 /DF/keeq3Q144AwKdCIwpGKVCURrFWNzLoPB/WgrU978w//54xytuNLBSG2AtRGSgFX3D4Lb+9M
 udLvDOEtBZgI4kKQgrwz0l/5gZIrPc1SxMZVLDdKMRyL4ml5NvywnjoEYLH4GkdMfiaYhxFxdAX
 eY9YatTW4VOtOre4UO3jLgRtuFlYNG0TQrm+sWrM/bzdqgMM9Sd8x/+meQFhObYVGaP62UDkemV
 9m2HMcdQ62n2V7gwotZSqUiqu+ZCvGksFwJHPX9ayVE7DB0aQ7WCv974N6aEru5jNwIVV+WCNIV
 r21PGSSO6QZ4LHyUdbu4/3Amvk5vkeJdU2IJ4ovFr+FWKWkHECMB6I8fk0g8WsmUxrKti13aIOO
 KJj25XsaaYbtakVYD45rwtAT3ep310ZZzVN6n9kAPAJ90nZ9HzsALQvodrMFAdoC+lJ9tRJ4xHJ
 wCOUe/2ClfFC/j2uGGXeWcIqFsOSO2ZhhKbgS+69RNNZr7DlOiWNqFuWDJyrIp30Sv3kSVhwTn5
 H0Irwj2J76PssaninL0jTIF4awzGEvAktyJHodBN4hDjlzlH7Q2nMg0A2laEk8Pkf8gAj6XYubL
 p9Za1Ovp1/bvXYQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: 6CZtG76J4TACEXLwAB_9Gn8cnVk2sAQ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfXxH0cPPzTCywU
 YWIxv54E45qjZPPYGnhrQs+PqV1JFRFtgp86vChfTX0ugMVm9CoW5RW577L3Qfmfg4p6KUwjD2U
 /0JUwaKY+Jpzw2zsCtfSza2K3iN8ezF2K5DAml42voEpJyuMhP+BM9HTph8xyW2gHvjdN0M6vNf
 9toUE21L+JPfmuWLpeidLeCyqRhV6XwKntrhn3e10IxcadxQYYKgxnQL4TOj6hT9kGbJpGKLub3
 wTh0lhRbiXFRrQAYylK+zmq0IU/t7ktbNdm6xtkTetIXLbUrnmxFBqdB+fFRX0vDZFLpPuIKrm9
 OnKyyXZVH2H/BpX7zspYq6kMyj8nEGM8GENOsWGvm6NpnLaIju6X4ORo2bU5bjk84My7SpQsttl
 zpPlkDHvf7Uf8P+d60GquyEV8o6dV4bHxtIyxBHPdEtRIYS1dtCbrD8d3CG9i+ie9+mQWizzx1S
 hvZSW8u2uZiKx0gHZeA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b148f86 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WSaMw5yB1QCrmxH6U14A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 6CZtG76J4TACEXLwAB_9Gn8cnVk2sAQ3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4OSBTYWx0ZWRfXzpxTrfNTTLjM
 Nsyy0c6gaM/5xJFGr0b7lXMO0wFeboWTd/n/sPijlTvvFb/qSYNXXPtEqk80pmSqRoDH6I/kDoA
 iKA3BGE4yks9jnmF/Fq1vIfqABDoAhQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050089

Sashiko reported that the segment bounds check in
qcom_mdt_load_no_init() can be bypassed on 32-bit platforms, where
offset + p_memsz is computed in 32 bits and can wrap around, letting a
crafted firmware image zero memory beyond the end of the memory region.
Patch 1 fixes that by doing the check in 64 bits, which also covers the
offset getting truncated with LPAE.

While looking at it, qcom_mdt_read_metadata() turned out to have similar
issues: it copies the ELF header using a size taken from the image
without checking it against the size of the firmware, which reads out
of bounds on any platform, and its other size computations can wrap on
32-bit. Patch 2 fixes these.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (2):
      soc: qcom: mdt_loader: Fix segment bounds check overflow on 32-bit
      soc: qcom: mdt_loader: Validate metadata sizes against the firmware

 drivers/soc/qcom/mdt_loader.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-mdt-loader-overflow-fa009fc16041

Best regards,
-- 

Abel

