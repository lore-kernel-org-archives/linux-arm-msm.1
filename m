Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673453;
	b=yRGpnJiUH/9+G69Ih376hWgCd4YcfhyjZi0STP4qzIQwCA1jY7ZgF831ZN1THQDyePt+
	 DeYaXdY40RFETBmCfjdxQ7kX/owP2YerISlWIfRB1WMCt+fHei+17CTbcv/1A3l3OFpg2
	 7Sy26I5yt118re3BXeUf/KsejLeIbes4EiOByamjlCz+NziSaYSv9KDbWg/8wQFgPfhEv
	 WuMdUfjwVdnyQYha9e5SGy/s89orMFMoPAoBxV+wNoxqHFYCiabLAWaZSNnrB1x0Mrch+
	 5XVi8LOnx19zm5UULFFtfWmxJgv2DbliX9FD3+wEqAW0TSeHli9ILgHhuevGpqbtT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nvApR0ccJ0bMEVjdTEazaJKowUURHksxIOOrDk+icOQ=;
	b=QAePRkbo/WCAiRusK86ZVebS+KXtcoYUBN8zpgbdf9Ad9N0jZMgRVm4P19yf70XDD4zL
	 NbCwcbvAHDcYx2YoJY4g3VbsFDC7VyGIL90HGylmOgboj27pPPjqsvlWQXtxuFFB8O5mm
	 KoTz54vhVLQ74rPAWP8DlD9ygxF200tFf3QX3AIoj4HYi3RZWYuEXiMdfVhCQFwFCxofX
	 g6WjhbFLllXO10kgFqZCslaLtMaQB0id+sQ/ZR7BxHY7o7DNy5zEik5YP1OUPjUX4roiS
	 oN+CcFF6ZHNmt0nl1jmQzc5qpJfSA5tPOza3r8/hiNRKMOBVALYt9mSt4puHlOIzEqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f/Y6WoZx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pu/8TTNR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4633D606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 19:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4633D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f/Y6WoZx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pu/8TTNR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVUD4076409
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 19:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nvApR0ccJ0bMEVjdTEazaJ
	KowUURHksxIOOrDk+icOQ=; b=f/Y6WoZxCqDXANSXLpFEKuXnWPbu05RWENbRuM
	za/1+GhFf1PLGhDFJd75Ng47ILYBYo++KRdJeVnflFtPRJnKgPc7BQavyGUMFpoK
	kJ/KTkDKSrGfHO7X6LUzPRGUuFxxChR4eAsb+jTeMMese1Ra2XVccBBCZZdagVA3
	pirc37NVmMNXtragiFBpnQwm0WVpkajqyl63TuFkuA13zgD+aVg4i3660h//UY4i
	9hiNTINs719pdHo2TqzVamslkkX8QUIp29nx2BXSU8vmW7W3eBcsP+mB/xIf11Tk
	MVBThqK5MCjfmmBJRCZj8vUpswUmmIq7f91ocSo1oPDbzIBQ==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayjdvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:57:31 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615cc92488so2512447a34.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673451; x=1797278251; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nvApR0ccJ0bMEVjdTEazaJKowUURHksxIOOrDk+icOQ=;
        b=Pu/8TTNRvGJl55g1bN8agwM2xs+k85Nhox2PW/DT8fn8oAfM9GiiDQB+vr20VK1cVD
         lC3Gn8efsLXJU75LFEq9TnYRzU0SFbbt46mSLsexnoOdjTY0i+Db6h4YVR9lRxr0n0rt
         QydLZlWbc+X7q7p169/KaKAwIiwk4mLNLTna3uJDxhJ5F4qAvXiHPj6XvhJZ3AiR+M1j
         XSQgktVKDwD084DJKTUjmUjgUtYBtZsUZV1QfjpznGfYb9hwobWKvlypPQiUq2plcrL7
         CKBZLr431BGZTvG7gJOvML2/I6+35Cl51WaV3QMY+oUshnibBbrUFuBROD1b9//UZF7T
         WFPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673451; x=1797278251;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nvApR0ccJ0bMEVjdTEazaJKowUURHksxIOOrDk+icOQ=;
        b=fkHpSfnjOKUkhs8UKm7X7ssITgHDAS6N29L1EfwsF0Yt/lwtwOfTTu5r13RBvMnbNu
         CtWkWlz3wC1JEuCKdhg4X0YcxIomAkXWkwA4rXDZrij9b43Fge5ZvM76lt2G85aJj0UL
         Peindq5hE0aZZnvhsgmLDYys8hMopcRYxZNv/81wWFMLavI2q3+K2RuBnwmhk1bjn6eW
         OoGuUP8aFV1H+51ajCNuUANZncgJCkxhcZ1oUuxge97hw9Tu7I7xhFxEUHu1b+Mumct4
         /bi9Uf3UzeUd9i3vQCqITaSc/Qyiywz2IG4+SwBav2HcBvOl39KLg61kiV7BT7Y9h4NS
         LXag==
X-Forwarded-Encrypted: i=1; AL+hErFGoES7SOJyqlwldgagZqOgVNwO/p2eUQlp7vcQrzoPV2UzyNbJJaDd6yfMezfP4kiTk+rmZpppCUJUFRIC@vger.kernel.org
X-Gm-Message-State: APuU4Z+C8ywg4T7viLVWO8TjOEEhRyF9+2MkG5i6nuhNbeVOkZMflhcs
	S6EtgVb8kbxCxhxGAqAJr1eN3qBaf8AYhnPM7JZ8Z4WJtEETiX2XJ50lr/JQSzWtGHq133qn8Ft
	Wx+/rjNyauSP+a4iKCQgATh9bwKVhYehcJZ/kbQbxRJZZp2BtXQRfVtLvHt4WN1UEo40j
X-Gm-Gg: AZFdTZd594j37SV7bLw4S/iBC3BSbZMMhZxV1HzwS5rvR8BX30Uc9RTntcSnea+Ybkp
	NsH4G9v48nKswvqvchMgluqIPwjnbXKlo6FnPtcpCd4cB1W5Ta1BipUnhk+N6XpXz2MM+Ff9PtB
	F8u1d+9AG+Jth+qIw8m2OW2PHU8xUctmzKNIi1drbK8abnNuyFDNzpKwjbsywptOjJa9YpbFIpy
	dFHAtxgI9729X0PKJ5A4R1wR+WEJhdhpmZtVRFY4tXzNORSSQLKALSGu21MSirKyLPYrmDLcB2j
	Rpg43t7HPIelaCOvTNB3Ir9MQBslWJ8C04ZbYyK+b5AcIAa7nLL5DP8cgBNsgbmkx/g/w0EDnNs
	tU0vdXjNGup4nZkUai9hdCo24lyCDu+sQoTC/u+d9sj8De8Ie+yhihYpZWBJIT+/iHxCORA==
X-Received: by 2002:a05:6830:82f6:b0:862:c9e8:576c with SMTP id 46e09a7af769-863f89e1d25mr10467023a34.26.1796673451191;
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
X-Received: by 2002:a05:6830:82f6:b0:862:c9e8:576c with SMTP id 46e09a7af769-863f89e1d25mr10466992a34.26.1796673450721;
        Mon, 07 Dec 2026 11:57:30 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm11444535a34.9.2026.12.07.11.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:57:30 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
Date: Mon, 07 Dec 2026 13:57:25 -0600
Message-Id: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzMDMyMj3fScytzSIt3UlALdgoxKXZM0c9M0UwtL8ySDJCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCZlOK3cgAAAA==
X-Change-ID: 20260622-glymur-edp-phy-4f75f5897b0b
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1390;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=R5Y9Zhvb6ZJPjEUFcUOBqJ4bFd3qU5BT6j8pGDCV0K4=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrFw+pAteZDpnFeWkL+2LwmejPjX0z5WC+rn8gY
 msY0yx682qJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxcPqRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcXeoA//YlI02DL/1XOQui8E67K59iuT0pgFNKxJreSQLyC
 hWNsntpWDGFgIphO2AbHzFoS5uWQks+kfYZEkXGaarkGcM7nwru2tDrsB9vnDyfMnnQblz+fxZl
 KvYFONVHETU1O7/+ASH4SKHuOwaQtGHFXo0tgvTLKczw1gjJ/ItNZAIe8x5LViVXoY2oBWh3cJ5
 fUiXLnmeN5PE3ENA41yekSt5YBziCBW5ozxntGDohdI+jhB0P59IVjoXORiNa1YGbj+j88YuXlN
 d/5wpJWLaDrkiw51yNKFqvhg6QOyyhi0+JyALKWXMViIIDdemn32pJU0EYJi5oSo4+98agxMjQS
 5hFNSX2v+zldqpFIwvRrJnLePn2NSc2OKFfWheBZvIuZBuqxS/muVMey4BCCDmFS2jYzpuGpdHD
 Y++q2oSPOocCOwDoNpcHfIwbi5Lb9Yz79zgArBqPMvqwBRpdXSZgykT6W7HMCwj4UAq1lXhvYuU
 WQ4rFcgmSBnKtq1AMdXZqu6MhTwZ28hwwuKMqGWqTCtg9ZNkEdl+pQr+Za71OqMqK2XxDrUQXbw
 rysUiYdXCsSIB0P8Pqdq+wFFuuj3yfIfhPZ6lug779B+1AUOw6v3Ga8XgFT+M6yBNwthzXX9kyE
 sP43ROCgAAHM9dmrsYO5cqmzr8EuR4TzqvQJY1plWpoU=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX5/HMCPztvhnq
 N7Ctt3sRKrYBlSaIIzIgMTiGwpdHLxKJcB4zHU22iqm72ajs/QgoelBvwj+4CDeqCPEM8jpRjxg
 DeSLfl8pcJnv5VwGWPciiFjuf34iZgIKsMsy+C2xzh2e3CnYGmY/F6UR6BseOx800KqHUNkqY/8
 9E8P2CGhWf748t2Y0qlqQUy49aWoudVrlJePurkztGp6lVZ84YGRwSe464pc43U5n7sslTtrFhC
 rU7Pw1SKUTUWomzGvm+goj3w/0ygoqlDbvYC1o2iZrwkA8Xn2ykZCQlRihkenBALxqM6pONzcTW
 QIiG5tGysuefaMVw4W73kt2F86XUAi1SCmTQFnamk0DsuesmA9t0sDzCz8aW/ffpO/23RnRbNZk
 qVbCI6LrUwzh0ObC2t49SyoeMS/9iGVUvYHnaZJsOzTphcuFO00YURUP1rh1veUAolzre8ISfN0
 vVXOPwqvn5r82O9gslQ==
X-Proofpoint-GUID: gR5oGEGimrU7F0_nTdpymgpJGfqTK6Et
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX2whc/tqUpaDF
 wIu3Tr5eAmiNYIIcEJWk/DNRd+uirvAlNWX6HnE2qxIpQ7dwzDPNCBxLK5KIvqrKuAaNtggdCuk
 B2BdjA8OZxyXbK2d6V9AlkJKQpraVUg=
X-Proofpoint-ORIG-GUID: gR5oGEGimrU7F0_nTdpymgpJGfqTK6Et
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b170fac cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=MeJUL5SlBr2Nhi5UW44A:9 a=QEXdDO2ut3YA:10
 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

The programming sequences introduced for v8 doesn't work other than for
4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
1.62Gbps PLL lock isn't reached.

Update the driver to match the documentation (and Windows driver for the
1.62Gbps PLL settings), to get past the link training on lower
resolution monitors.

Changes in v2:
- Write swing settings (DRV_LVL) to the correct register
- Configure TX LANE_OFFSET
- Fail when asked to perform after-PLL with a single lane, since
  expected values aren't clear.
- Correct confusion between LDO_CONFIG and LDO_CFG, make sure LDO_CONFIG
  values rate-specific
- Drop 0x20 bit from LDO_CFG
- Initialize correct DRV_LVL registers
- Fix bogus AUXLESS_CFG1 write
- Link to v1: https://lore.kernel.org/all/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
Bjorn Andersson (2):
      phy: qcom: edp: split power-on sequencing by PHY version
      phy: qcom: edp: update v8 power-on programming sequence

 drivers/phy/qualcomm/phy-qcom-edp.c | 623 ++++++++++++++++++++++++++++++++----
 1 file changed, 552 insertions(+), 71 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260622-glymur-edp-phy-4f75f5897b0b

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

