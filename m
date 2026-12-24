Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083148;
	b=s+8paPMc81jI/3chxFiR9lIi0lX3YPCiZUbvOhugSGkMEREA2kGh7tkswLY8Kk9S0kxy
	 iVG2g8RGm4EAoeKrjXxuXj3yCT5xAeXknmXuxyPDFIjo3DZE5ujLnPXO7ERCJxW2pvH6X
	 SwoORHBqRuGSRVbGdpNjQesq9zUUOP8HOpxxWIum8Werdh/GzK3f4TzYJXo/xxba1UEAO
	 Ji0hInAWKWzXOv7xOmXM6BUtRKSZ7fJMikAsC4yqZPZABtRZ/lljzR6rfVv7JzXqhXMb1
	 9o1T5GmGBJUN8BjnNf+NpKwyF05LTxRtQFAvbJEMzeWszOVYLf5rUHzL6ePlWEFLqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
	b=4jv52ULHoZJaH3LHJRXlMwnab9jGNyVp8TCbbBP59ovfqy8HZ9KwRWpJksQ0p3EeDSYD
	 DW7RuaHaRB8pe5oLnqxVnrBDtEeT3IiWWj+fykCsEI4Xiv0NCEM22Vz84nx1O44x6hvId
	 mffCw/gO881WlF2dZSbm0/R4G/7WZc48xlnB+ZG6qWOoftdkZs/Agutv5TlMofwXkcuho
	 esjlfiyDxLqxo+sYUiTNTfO56Awz+s4TDUiiEdxLPdoz6V0lQ/2g0yGFXljq/f0XSsvmU
	 L1ZdIARFR3H01X/vjnOjyHEb/lbkLPeYNfYcmkCuIn3/pMoM0eJr5Fty5zwJApcsCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PDM31Hf/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLOQwbOG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C76606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C76606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDM31Hf/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLOQwbOG
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aCX4298004
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3D0atcA78NkUMRBAy63nkg
	nzkeFqfwkxO6PsjhDeEBo=; b=PDM31Hf/l2YADhVOsO0bg2rz1IJTnvr+jOSr7A
	axxC47adMUh1+qCPeqVknzxQNNthpqn0vK7A/cdr4RqEs51xKk0nxhXBAXzAxR5A
	FNDFtPfj/oN7QFVkq9+YZxyOfzYg+6wpYuItAwDMFXazI+929APIXWxGNnRilrDL
	BNHnMH5r5UO0eRdEtLWikIFXl7KHIuUYSzrYRaYjkwre7VbVolSBblRbMFn0kpEx
	4AjDpZJOm+oocwehFZDG54UJ1oFyJpQrAlYPPMjzP0m6fnbzrA9Mssjx5ut2Kn+m
	86eiFAM8FSlt+B1cNXdIHNAqmkK0Xz0frtim0rbemZyWvuFQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbcqx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:26 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95306fbeb58so574216585a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083145; x=1798687945; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=RLOQwbOGj4KxVO1ovfHUUyYlgR5L+IDed57NMcWY0S0JHtAchBVlusLduQTYT99c9D
         O5NUENH3a0T//gnJCmhpu7qM8A+hw3AZ4UJCedm20QEtFaKYD72+EdgYkhuc0mMrnaFR
         xidm98HfMPRzBcxDkQSD75PHHvVzR8q5JbCpONvHd+mV4L7uG/tRFlOWUB422QarUZ8w
         4u68dWWztZIXRF+MuYYn2c90GJnURGkBO0OUnxM9nbBu9x1+BU13caUYlQSc7hTvnK9A
         jcBgZjmWpWJe/drCQZ+KMsaqqBBYHZzD2j6/au1apD4+YZIRB7x4okTG2SYZLq2g2yst
         1mlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083145; x=1798687945;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3D0atcA78NkUMRBAy63nkgnzkeFqfwkxO6PsjhDeEBo=;
        b=XAFxZZ0GdjMXe6oX/h0Esw1l/xPTXxKB6Eb3w85V1BAT71Pu8adG/0DHrCKhO4azQC
         e7LtQfv/RZ4Asu2nipjnYmNUJElms2o+9ARcL1UIK48zmmohUCsyGoOYg+T9tBllf2Rp
         ZeLObsYl8iAaxGlCJa+ZA+9n4t6RKv7jgwDK6oJDXdqGaXiLRwkDI92lYHmd6VpibIMU
         H4RImNy2+38M1o8qQUB+AbHipwFmrcXuR7iw332CF41S2gw1fnZtkSI09reoWCWoOhwG
         jUyV8IsHXsD3PMCQ2+OlqFhYKQsUEVk+01znO75U6IkiLKsf8dSDjy2SLzZC9WblaMlI
         VE+w==
X-Forwarded-Encrypted: i=1; AL+hErHFBh123jr5Ua+CftJJjluROG272GYRnxHW3WKzZWov+o0zveg1JWgEpo7leS5ZODObjFQM83uxVz1wplED@vger.kernel.org
X-Gm-Message-State: AB4q+uFUdggac/puz8slS5frWhRGd/C/aV7/4P/TERxly1PPveVJ+AgW
	B385/8sgq/rBLCWHhtJAbOkup82f1AKhwxoFYkD/oj27qXTAwZknonsmgSLbTdPvdFDPsqsh0fU
	BpgnmbTqAb3iAzFWb0oFAWB7V4x3uA7izQYfIdtElv35mlZl6k+yz5WVH2d056YDLdVXd
X-Gm-Gg: AZFdTZd40zHETlncrJjnawLz3/ZhwMpgan4lO1PerghJ/xBFUt+ki0x0gi4X7GzuaEg
	hRzYsOwQRUoAs7chIBpT0jQV+buwVt94DcRMC4b4qaVVjDHErthU1n1wTt4X5Tj/zceI7aNGtvb
	Kx9bAy/mXucCMimwvMHZ2zg6x3dbuCJ2sSNhunOpydGwgTM7DlpdTUUPDcIcyi9q8whdaNZfMWf
	UuXyplNcvZ6cpZC7ahQr+8qKbadfPJhkLXN2N/7hdxxmlP3sCMXmUN/yHQdPzRvjWc/Wz0oJVTl
	bO8yUrUgZP5G3pUt49tQU1WOeekUABsxdMijsrhEINZGTjEAQrjC9oIZv2LbICqKBmwps0Y4ZiO
	w5zxYtP/sp8/aWuQ+N86sUypCxpERW8sL7z5lX85cR/sfzN2lwTlX7tPBCyVwn+nXe2dg6eI511
	txLFyEw4IhvmLOsFiVBUOGjv63g5tdho/SQJwp4vEH8K5sUBt471OQ7mC/cpkXR3jQSdtlKzi2
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253833285a.82.1798083145542;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id af79cd13be357-9562bf09f0amr1253830885a.82.1798083145144;
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: qcs8550-rb5gen2: drop PMICs absent
 on the board
Date: Thu, 24 Dec 2026 05:32:18 +0200
Message-Id: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEKSLGsC/yXMwQqDMAyA4VeRnBdYw6zgq4wdbE00Aztp3BiI7
 27V43f4/xWMs7JBW62Q+aemn1TgbhXEsUsDo/bFQHfyjuiBOdQDJ8IuGKcF50mjofgoXpqmFxe
 gpHNm0f+5fb4u2ze8OS7HC7ZtB61HoXB4AAAA
X-Change-ID: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1610;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=98pIFbVvXUsk3O+g86HkXMCCidjcxYq3RPniImykI/E=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bOJJf+oDjGFTWhoafUNBeHtS8WN2lZ6RIoa3J57z5T7
 +0/35/qZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEXPg5GLo3OBot39fwKFAp
 XN/Q20f3jLbEhNZOj4WHf554OlfXsJ8hflrBkwbW15ceuzTKZRfH+9w2kn5k4zbJPHN7X4ECf7C
 Hko1QkdCP9Y+KPohP19inIXU98U5Y5Hrxpecayy2LBDxsnDIPSi8OUk0K6ZfZvMi2azNfymueXT
 3OUZofIlMV53+4973P2kLh6ROmXEm9qfenZr68M31+r6CJ0p5/QW5TDq+cX6steS6kt7vc/uPxQ
 6duWyfNPfXRrnrHxIIup9L9zHH9BmknOGRUizZPdb+13Ghedv+6COnwz48CvXcqmGX/f+Ifd39J
 c3FRgt+WfRf09aQ0pZYXJSlP1WgUCr6y6FDdGTO9azwA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX4uvG9VbosbFh
 gU+l/eHIkoMrZI7yxfOQMLF6xezXX3Sm41wz2Kp4RpYH8FMpOfrTshbM7X0uOUb91PPhLmgYB+G
 Gy/PE1xIom4BrMjzkefs+jsr6HfLsYU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfXxEjy70FRREd8
 52J++3PCTvKtPzHiQfwRDX8rZ9ajOKLnSNscQNOBci52m2Plmmyqf/Vzf7re+KPZ6X8HtrZB5VS
 iNT5+sXBhBUTW8Hx+img5riI8d125otHxsff9+UXpUbFFcvzdWwdw3116eu5s2I5biKRoUVnmDz
 AQEy6gG22I/wWFRG6k/EXfGUpB3iuPB7EYAYHCmJDkzX1rVoDkR77UeFolW9Tm1eYlRbv8AB3k5
 TRqEGFCFM8PeVM6I7b6v9zV4WHqeK/9+xI3WRqQ+1cFt8NwEKj2Nhf8ZIpzN41AzwcSsOe0BwuH
 hWGACsih5F1Fu53W6CJ4AVsbi45x6U9FDh8l3gDpkJTbaAPBzvOrZ+cINhMRtrY8ghOoz0b/F/T
 lDTbDOF90RTriiF4Ry+YIcT4JrlFAy5LKS5QwXuK6WF3ytwMQfMVq/5rvQdYBHzXthOZ9U3txXW
 etgSHQTQs2IDzwUKPEA==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2c924a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=1KHgKJ0_Co2gjVTHrvMA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 8O0_eCYvgbiUgt2BlmyEXiVUJWiR1NPj
X-Proofpoint-GUID: 8O0_eCYvgbiUgt2BlmyEXiVUJWiR1NPj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240013

The RB5 Gen 2 device tree describes a second PMR735D and a second
PM8010, which the board doesn't have. The SPMI arbiter warns about the
failing transactions at every boot, and the PMICs, their GPIOs,
temperature alarms and the PM8010 regulators fail to probe.

---
Dmitry Baryshkov (2):
      arm64: dts: qcom: qcs8550-rb5gen2: drop the second PMR735D
      arm64: dts: qcom: drop the second PM8010 where it is absent

 .../boot/dts/qcom/{pm8010.dtsi => pm8010_m.dtsi}   | 45 --------------
 .../boot/dts/qcom/{pm8010.dtsi => pm8010_n.dtsi}   | 45 --------------
 arch/arm64/boot/dts/qcom/qcs8550-aim300-aiot.dts   |  3 +-
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts       | 70 +---------------------
 arch/arm64/boot/dts/qcom/sm8550-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-qrd.dts            |  3 +-
 .../dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts    |  3 +-
 arch/arm64/boot/dts/qcom/sm8550-xiaomi-ishtar.dts  | 11 +---
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  3 +-
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  3 +-
 15 files changed, 24 insertions(+), 180 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-rb5gen2-absent-pmics-f6cf6f77df1b

Best regards,
--  
With best wishes
Dmitry

