Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352241;
	b=AgOjXDXhBgINVJqZeygx3Xi5twDhBbg3jxQVFt+PW8QbcEYvpzE1L5ovqUytd41TwJYQ
	 1n8TnkTvl2Q0mRzssDgjop8ESbcnaiX1RoAvxQKuiYm1JllnYDi+Nf5zDcLWKw5FvZQb4
	 k8v1KCRtXew8uFsmh7eBpOKPyB+sBSa6DKPI+ff4kDq5oSgJc4TzKXKdJCKS3hqUWvHXd
	 UoCSiJKsdTAPIJmi8iObFQ8KbUaXuClYuKJ42s9lnsw25gDU03d7BF7tgulDTMorlLjYU
	 wZSu/Gdv0JKibWGf9VTVbKkECtGK5p14v7dqhj6ZN2j+c/f37uh7c5GCz6vSy9k6Pmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
	b=UG3uX0QQPTG/3/bl9wPRPOgzx59QL2nnfjKYaOMywejE7w8fzmbCBSMbF+QOMv5FZYS/
	 EUe46dnsDb5Ri0tvlUvQN2DEtZftapJIfa6/Z3YoUqbxaiI1jbYvOMv4Z3UHk/0vJjVbr
	 Dyssr2NTtoG+RmfW6qZb9t63Pjotr5ZH7dacAhFMuL4OWY2vtB1QeLnRETXb3ATWq8bPQ
	 SNhTSo9dTwrvW+Nlc16ThZpWDeRNu6+QwSb3a2giC0IZAbey5jWPgwsDwjgksASIdS+gq
	 J8Kt1LFXF7+oMePF3leG1lryyRs+ZSZe5eLaMGnhJszUmV6ATyJHsMizrX+ZLtPDB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBujPVlg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgOorwUG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0805F606A337
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0805F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UBujPVlg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hgOorwUG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1XEm065308
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lcTh0NDyTkl3t6wUcVuDU2
	4hdwlndydPBjm1cmkM3lI=; b=UBujPVlgPklg/J2PQPfMBhFXDlHZyuj5CjBOgL
	rQ4GM92Q+9xjKrF2KCIUtM9uZ2oJclruL6vHsBMzrsYRlpyPFbAqJRsHEhXuIKMt
	dvB/V5hCiwxrtYquVwsqpTAOzT7QkD/h+ZRt44p2MfKe8hRGOXGoTu9wkk3W0yYK
	03qla2DLOLY0xH0RnjAoO32bCjbJVKmJWjsmb9UeakhtNiXmpYj5kpIhp2BF+OP4
	j7goJNUDd0QDKG35WhklcVYvH3HVxBd42M60QY/+3bxFFOwEgLFXDHCoTtBlyk9P
	3UFDM4/eKLKC1HWfPwumcNq9+aUP/rWt0pOMMXoKLqq7AGMA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53akq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:39 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db39149cc5so173260137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352238; x=1797957038; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=hgOorwUGkx2r6xlIljkd/ci4aWT5kvRl/sZSdjOsqSRAAL/nv7vMUk9Bd/i9XCHsDH
         w2zPBdhqQx1WVMaBM93+YoCMi7dSUlTK6Dnw3Vo4pnFEcdIlaehJlnZ9ruHR2SiQmyY7
         cSoX0zvgwMIEUz1dbpcqitCcqyH5fUNBwspMf0faFHoMe/Nc93ItBw9ingucDtCGMBiM
         WCqiueGmKKmNXcx7ZgFOVnon5UtPOsNqJAhwQ73WOqZXQx2oq97LTW1AGaQUvT4uzPSu
         qkhDE14cLLOr10UN4raGN+S25awzkVekCDtgDszQgZ0E2pb4kmMSdj0PeD8+hW/W5yCY
         IazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352238; x=1797957038;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcTh0NDyTkl3t6wUcVuDU24hdwlndydPBjm1cmkM3lI=;
        b=Ljp/PTtSNWL3Bk+uiFSn+m4GROr//4H4E5mJYNEoRXfqohha2rNC4HLX6Eu3wCymf4
         H0CYjMjBArLuiozOhtPK9fHbjrMI5Ls3mYzA5hYTTxA/qnXkMUu8U3HZmTiE5xf6f79O
         Cw3rYKDQ/YIVZLbnERvnzKhz7JNDFjyOD8rAaK8zuIykuI+TwK54AXtzekgq/2JP8GZn
         6nCCQMNidXlX90irxemqoSwVM9ByJkoKE9VIbqJUQd6qP3B0rUvIQRack1lJTQgQLpLM
         xg8F0sGsPmEN8EeKvVgyulTtOxKpHpZHNwd8rxLpZDkeD/9U5djik7rK3P9uKwMiFIL2
         wBxQ==
X-Gm-Message-State: AB4q+uHmGq40U7YvjFn1XfIQh7BPLJBpaKQrKlWgbbnaUTIPA26X5o10
	UFoQ63iMm97+Yh/fad6a1KkxhdLwYkX+w0wFeSCVmtVfjfB8C1rV6A2nZF+6rQJhdNuyhaXq64G
	k2fNbuYfc12xwn6g9L8huAXYKQpl7aQJDHGiIAZvYyUSqV5gHvvC2+steu6DSwR1fw6qgxqZUVq
	3O
X-Gm-Gg: AZFdTZcCsbjXsNhkq+YCtnB4b4ZDF4PicMrBzRuMoIshOrENs+/dIWohHF0KLGIJiIU
	ktQCn1QWj1MNY4zkuLSTB66mG6i/3arM2hj3+hkFtWciRgCFOyrDPH3bWT3L27Llk7t2hgo2zs7
	mQ4z7EJPTUfX+D6p03aUP/6KsvUjR2rMO/oYZlu+IlllDwHWcrXts4sbwZAogmvTbS+W0CwkbH8
	xU0ZopOpvSrfz8AHMHix7b428xQU6phHVy2uIAnXU5+gwcpN9xgP+843gLUKcbB7dNAiIG7hJFc
	775faq7Cf8Ril0by+qs0pJjgYg299w3nXNMugrhNYYcAVUErtL1yzXfl+T1C9SlklnZmcSeUKPL
	PXQUzeTu9khWsaoWqmQQufd12AFPCGadY1e6LB9I8DSCo9ahJ2UDjXdcpZa3Mbrt5/u/vdEr1Vd
	ZQg0thiMp005K2E2NBxoQK6rA/i+yRkz6U7PJggJiZM7yTud7n2qk1dK4mdsDutRHg3fXdGFli
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141191137.18.1797352238192;
        Tue, 15 Dec 2026 08:30:38 -0800 (PST)
X-Received: by 2002:a05:6102:5494:b0:7db:af8:66dd with SMTP id ada2fe7eead31-7dbbf304ee1mr1141128137.18.1797352237584;
        Tue, 15 Dec 2026 08:30:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 0/3] phy: qcom-qusb2: sort out register layouts
Date: Tue, 15 Dec 2026 18:30:16 +0200
Message-Id: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABhrIWsC/3XNQQ6CMBAF0KuQri0pU9qKK+9hXLSlSI1QodBoC
 He34EIWuJnk5/+8mZA3vTUenZIJ9SZYb10bQ35IkK5lezPYljEjIMCJIIAr+8Ld6BVgygmRnKl
 KS4Pi/tmbWK7W5frNflR3o4cFWBa19YPr3+uzkC27PTdkmGDFdMUYh4xBfnbep90oH9o1TRoPW
 vgAW4BvAYjAsSx0KajKSiX+APQHFEC2AI2ABkGNYLqodoF5nj+Qjm4mPQEAAA==
X-Change-ID: 20260702-fix-qusb2-3600a65bfcae
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        stable@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1572;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/DNVw8SLmI74M9q9F1nta0Ki8mXexB43l2n/QdkbQ3c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsaAjLthVsXJjo+lY8g8yznvtqYcm3qc3pQj
 BQhgkBpFm2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrGgAKCRCLPIo+Aiko
 1U0FB/93zZqRnCtYkSqgalQqdLBW1lbJKgKDZmmuiO/MQzzvshE8gVvLvWnwlSsWitLmUJbyYq1
 zi9O0lqtm+pz0uQgh1VQ5JUPZ54cYOV4gJJfq4gO1JNTfkLnVOy4OBsyieXXLmtK/qXmWp36FNs
 kz9EQoO4zXw3xzRvqsAFgBozZs2bygwoUmi3uAn1CDffvoLwLCk6jTlZZdoL2liL8idlCIs+VQP
 2TYwyhAA41SspdKN7kpdnIVmbxxt5Qo/IwFX8VbE+srL5w0jY9x/f7B/94xVXod7ISfwuSMp1aZ
 KgQ1T5pndAGWyjJFUuAT0Ybjz+243uiUcYqhLYRVLX4F1I4t
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b216b2f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=vLZ8uGs2IYTldnpWfJ0A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX/GpKXMM+iHea
 akcP0B595X8nCUQkIBu4XhzLRAUqNnCe7shJymKk/klE1MQwooGABaYBt0KXVxXLk3dIY7p5Nmk
 2Hv8squ5VdIkGzr0ZTOg1rVQJQqkC+hw/zjnUHiClQaybURbPk5RZee9i948LyCsq1gGvqmnctH
 qP6gv2nSxEIxdJ3rWgTOF4MUbkMdNptFhRru7v3z0zncE90xlxJrO4Ovf+BXJ9AKUKSibdK9jxr
 vfU55eQn2eeGjSGmefWAYMq8MKDezaQo6aJm1ED4CCT6v/ksnXEfloWxLqMfZ0L7pLDvBjpLxbO
 gilMmDvQKiyLCnyoWxT/wvnknK5iPtwG+EsRyALoCk7vX7p2D1q9C9BCTTnh5cKMI/0MrgfTOWh
 528ZtY+lfHO0qvEbGZVHBov9nibGWfSQCaGkW9xoxUtk4UP1UWfAtA7QF3bpNC23tMQZ/Ga5Tkk
 0zKKVoX4dwKsZSJLWTQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX7XrzKmLFvMe4
 kXRAsol+5cMggEg5luIeCabkYH+eDfxSIVH8As+GYlaidZnQEvXme/WC8w64yu2ypas66dwFqxV
 ZR2NlhlysS9k+g7pu56O6wMqZi5sevI=
X-Proofpoint-ORIG-GUID: jAdNAndbt-KdHHLyu1_JfbyTl4LfpT0O
X-Proofpoint-GUID: jAdNAndbt-KdHHLyu1_JfbyTl4LfpT0O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065

IPQ6018 and MSM8996 use the same register layout, however for historical
reasons ipq6018_regs_layout ended up correctly defining TEST1 register at
0x98 (because platforms using that layout didn't use autoresume), while
msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1 layout
entry. Fix handling of the autoresume register and definitions of those
regs layouts.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Rebased on next
- Mentioned enabling autoresume on Shikra in the commit message (Mani)
- Fixed typos
- Link to v3: https://patch.msgid.link/20260920-fix-qusb2-v3-0-c273e75c9fb7@oss.qualcomm.com

Changes in v3:
- Rebased on next (Vinod)
- Link to v2: https://patch.msgid.link/20260706-fix-qusb2-v2-0-8d9cd73b1db7@oss.qualcomm.com

Changes in v2:
- Reworked the series to enable autoresume on Talos
- Moved autoresume description to the regs layout, it is a property of
  the regs rather than a platform.
- Link to v1: https://patch.msgid.link/20260702-fix-qusb2-v1-0-b5cf55621524@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      phy: qcom-qusb2: enable autoresume on Talos platforms
      phy: qcom-qusb2: correct PHY description for IPQ6018
      phy: qcom-qusb2: describe autoresume bit

 drivers/phy/qualcomm/phy-qcom-qusb2.c | 55 ++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 30 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260702-fix-qusb2-3600a65bfcae

Best regards,
--  
With best wishes
Dmitry

