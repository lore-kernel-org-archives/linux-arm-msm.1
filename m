Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349537;
	b=ovaYtU3qGajQfaWJIdh+PY8q2kQqCY/roUl+wnFJPfUVk5iiTRGi/hwt0cGt9IeCD6JD
	 LLGMyH7GiJnmwcDN8vrYxulMgtemgBJEwKfvFi0z6Di/RuF1QRxwpIofeNmsox9FeiJox
	 zfpK1UfkSMPE02YmhPJKlHPAm4Eb5nxkSeDzYUGoXp1kYqqOZuGJ3CgKF7W7rlAgVw5BA
	 MEgUevHwWBLpDY9zBv9+aqKBhzWE/H8zR4cP+lCk2ni546F+oBSWcAko/AJb2YUqFSK5+
	 NX8vPwmhlWDqx9ZBpZcKV+J6N5t65vzDpxE6epAjL7O0ANFIAVG5SwrI3i13FNnmvTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
	b=wH+L1q2uaWEJZarsKu5bYPiiPcbvECBv2ZO0G8BWiZrebfR9yFi0g0Zmq6/kWoIty9DH
	 23zkg9+roq5E+5pQhQA3T2sequzO+atHFop7jRQr5++OWZr4DhU5d1WyPDvEMXv7QmwX/
	 4lHDCWBGfMvxu8CKr/MopTVeWBx8vtgf7QYCvC9pi2sDF/GYUfetoh80aZAtWH1a1AguO
	 iXKZcNzrqYMOtJbHRKOBWaUuwv33wBJ8VkXnbQ3iLNiFRneircRQOP7ZBExAg4K+Rq4vc
	 cm2R872D+bsFlo1GyTo0MmE/EYcxMolyRPe7tGBjcZOzvCxKliq0mkzzZu82HnA/6bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMmcnPzc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC19606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC19606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WuvRhM3J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iMmcnPzc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pES469213
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fK2StTnocB+QmdhBd4plH3
	ksFGKxNIS5ZgbfpkqD4TA=; b=WuvRhM3JOj2lb2ll07G/+gBDXgYpzXkM+Jq08z
	u9KRwt9XZ0L7Py1hxJ+laJB4deva95NerH4BQViB99VoWhD2ZwpHBi6XMrj7urm9
	Z9Af8EzSS4ptRSk+Wsc8s2jSSDBTDQlk8ANvtv+blCqi6+2+uSqiC3P2VL8Mokon
	q/ejZtk7ytvvH1TYu0CfxhPBsHULNgZNZBwTd3LxkMbNThYIf2dQf5lGFPfST7p6
	y5uboQiTXHpmJRdAGeG5NhA7n4Fq+o5Ty2qPpk1LlSX6qdvD4PPkRG1EGxDVDQWr
	yHeSaOL2jmwKJK50Wuer9bqTyM+WlS1ZsWtMt/p8QlgsoCsQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt6pb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:45:36 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2ef6a9f18so607039137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797349536; x=1797954336; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=iMmcnPzcWo8EqtnWB150PNIhUNjwCTtVSFoBcW7wgg2G83NgfhicZgv3EJQZIhWoVg
         Dt3LVWnVCeloD6Wf0Chvb9uMvVqwmAmlrcgRDbrn5RfLQL/ETxkHo3D/imsdfpUPUWwf
         YQZh9E4Wf//ywGqy3YlZD3p+CWFRjv++Il1qSjlNukFodnRR/5X78NvXc1KHXyE+vceU
         Mde6N0zp6gqIPm4WKju+SObDIhqcxsDivzPXTziSJcIWL1tDg9tumyBgyKTptVsUDqwv
         aS0OcABCzYeei3PzOIiNhuiNmLhLuWnTySnuTaiTxsUng5jxahyeHFwflBOxAgzali0T
         xJdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349536; x=1797954336;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fK2StTnocB+QmdhBd4plH3ksFGKxNIS5ZgbfpkqD4TA=;
        b=sKK2IgfE0PyYy1J9Zk1bG74ehZszsnGrQDlbLwk3MFkXdAA04zIr1mg5MEbCIMN6fB
         vSznB1LlKsPbrY7aq8COxDAfJ+GR/llj78efRP6wbH8BElXXc2lj+rrFafdlWh7OTYXP
         n8bY0/xOCKvp5jgEcp1BmNbcHpfbZhXQjrXgIBOELYBN1SYwfxIyjQBObrBUDW06rbYC
         D5H2zjg2KLl/jdWSNnBlAiKVB9/pSypib5VpGsuY2v+jdWJMHrRhUswiL1BCRaHtstSX
         zUWJl38tLYeH4Gt9ugj/4bIBLzKq9042ZZ1u/jHsaLwuctUi+Se3OKK0MUX+XvuEj6h8
         sIOA==
X-Gm-Message-State: AB4q+uHr4QVqzsxYFgChWrgKjahs2Ob8WTFOC3EvVrs/hv3KndGw8+XI
	9GOEWII7qSpJKmex+fkpSzWATJ1IomSCbGqs3TPovbNLdCK5DKUZ15lTISYnxZNoN1jnv6zS8Tl
	UNLYZfW+tOj97yVrA6a37Id+qg6SpLWM7ULj3TQpmUWoLwpERCv//mKXtofmLa+SCb1Y0
X-Gm-Gg: AZFdTZfFNLmwnCj+sKnZEIwZAbqv5nL2RCPrFkN+ToVX0qzwpotjOkYAqw1nsySDhSk
	8MpN3huXdzIBVCjBqP/63JMoq1ThZ5CD0EH1ECPI/zFr7xYLwTCWELkFwQSCFUNenJRuhT/iUfg
	0IagyJKjMrutWzafc3L4B+yUAnI0UW+DVZhuT/riFoh1+D38I1xX4ngpYKzYTQqr0fZgVW8VqGY
	1FoK9XxWf1Mtua2TLM5oMhoQsKZu9Sp2ddkKZtNHVhY/8ih3sE4DBGQ4lv1JfrLTt8XJ34Cf1HK
	JnfnZLEcR5R4h8xq52hNCfoyzlzjWmGlYvqwIin/y7Tuf8Cpe+/RN21aAskjMdNfsZod/S6JE/I
	RRLPZmm22V7XRSPsrm+Z5lxvVaLbToAtGaGyuHRoSVemqR3WWi7iVd99V18Xr2WV1S9u+5UoD4Q
	gr4OcU0vUNynL8d6Djtt4fuh79axuDQG++RFlHhpMZvjNcisbEJrPrZngHAG3TX4AGz2TnViOq
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128805137.24.1797349535488;
        Tue, 15 Dec 2026 07:45:35 -0800 (PST)
X-Received: by 2002:a05:6102:148a:b0:7c3:881f:b775 with SMTP id ada2fe7eead31-7dbbf36cac7mr1128780137.24.1797349534915;
        Tue, 15 Dec 2026 07:45:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm555288e87.28.2026.12.15.07.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:45:33 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:45:29 +0200
Subject: [PATCH v3] dt-bindings: power: qcom,rpmhpd: drop duplicate defines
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
Message-Id: <20261215-rpmhpd-drop-v3-1-5926e23c4f8f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJhgIWsC/23OwQ6CMAwG4FchO1uyDobgyfcwHgYUWRQ2N50aw
 rs7SPSil7/5m/RLJ+bJafJsl0zMUdBemzGWbJOwplfjiUC3sTPBhUSBCM4OvW2hdcZCx0WVNzk
 KWdQsXlhHnX6u2uEYe6/9zbjXigdctqvDt1iCo4dx5w8XR8yAwIGobRTykmTO98b79HpXl8YMQ
 xqDLWwQX+rnpSAAQRYVSSpVneXqDzHP8xte3JBT+AAAAA==
X-Change-ID: 20251211-rpmhpd-drop-f0294c41256b
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2787;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JfS9wUDna1H8M4yfjcjBz/dQG6CA7B22cH38rA4CWS4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWCb9SRQcTgrcKeY+As+3evyTZQQWzYrb0GNH
 Zp91YGMw0qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFgmwAKCRCLPIo+Aiko
 1TDcB/9vplqYdngYK/0K6Kq3L8tjYaLEnBVAB9PlQ7r/+AgSKFibx/S1W20jwq6pzl5EJeiu5e7
 hsUElxjpFm78306jt/6N1qDNvk7/bZ28YkktBdTUlUOj14QuAOXRatsDrIfVzogqxK5D0qey5G5
 DzEhaH0g6ALKzif+p3ddb4xDNcByKT3Ep89Ghnr/nGzxd8PyDVmY+aDn+zmerWLxYLskuPgrJli
 Z36KNoA3X/kfKmW2C0wpgsn6uTY8LP5Jrhmk4yyfiL67rYSyktETkb0KNwnpcr6SLmaVynLEVqj
 u9gMKPcVXMIe0ZEo8oz0gd8imfVUUqjbh3UjzRSBdhmfd6eZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: HESNxMN2tbAYlDrGLs9UrFS7i_pNJnOj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX2K1KIVbPJ3DP
 JuwLEEE+0hSfYxa+exaYfRRr4SjgqWMmhfWoMUoZGgdS8syCJmkX0KGE+Eix0VozrENYtMxPMtA
 Y6K0mQynFPaQEx1n5sckdx0RCcMrRGM=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2160a0 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=9tJH_HAqCXgXZ5q4hMEA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfX3FJJx/ShZo2D
 lZ+bhdqHIWZ9klW2Naotw96yspIXHt/YpBlL83Wch6z1lCh+5PVYij1uesZePsiHAy0Migr2rWJ
 EIn7cj9EHDnAf4CpsRrD2M9GLrJ0jJIlNCBt4ylK1n0XijAdztecPrvKh3NqhJfwUitQ60ywGny
 Ka2c4codzGhz2nNqQ7JAS3ewKoafi5a6l19whdognu+eNdy20vf5r6cthgTbk/iNPrPQm/IXJcY
 UmfRTOAXlpHIFAzZAHtb/cXgOQcNTzlJvfM3r/OCW0kWSeka7KI9ZpaPrp91cYrVF+zylf4tUhc
 y0ULmVkmZ9vcsNjIXBPgK1Eh7wanvU2b5+TZ5RHtq2z0fQKAZaZyO43K+3NkzgCHgIMDc117UiS
 Oauy8y/0cxTxCOT/7z7a7xYkWQrvCFvcFy2cdPlZwk/HU5ovAuTsbnqilZBijf2ro0f8y3y2O+q
 21Vs+0uoes0rhR+FTDg==
X-Proofpoint-ORIG-GUID: HESNxMN2tbAYlDrGLs9UrFS7i_pNJnOj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062

In order to prevent further confusion, drop SoC-specific defines for
power domain indices for platforms which were converted to use
RPMHPD_foo indices.

Reviewed-by: Bjorn Andersson <andersson@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Rebased onto the recent linux-next
- Link to v2: https://lore.kernel.org/r/20251211-rpmhpd-drop-v2-1-569e5e8ab34a@oss.qualcomm.com

Changes in v2:
- Split the patch to a separate series as all dependencies were merged
- Link to v1: https://lore.kernel.org/r/20250718-rework-rpmhpd-rpmpd-v1-0-eedca108e540@oss.qualcomm.com
---
 include/dt-bindings/power/qcom,rpmhpd.h | 58 ---------------------------------
 1 file changed, 58 deletions(-)

diff --git a/include/dt-bindings/power/qcom,rpmhpd.h b/include/dt-bindings/power/qcom,rpmhpd.h
index 92c8408dbc57..9f4f6100d793 100644
--- a/include/dt-bindings/power/qcom,rpmhpd.h
+++ b/include/dt-bindings/power/qcom,rpmhpd.h
@@ -164,64 +164,6 @@
 #define SA8155P_MX	SM8150_MX
 #define SA8155P_MX_AO	SM8150_MX_AO
 
-/* SM8250 Power Domain Indexes */
-#define SM8250_CX	0
-#define SM8250_CX_AO	1
-#define SM8250_EBI	2
-#define SM8250_GFX	3
-#define SM8250_LCX	4
-#define SM8250_LMX	5
-#define SM8250_MMCX	6
-#define SM8250_MMCX_AO	7
-#define SM8250_MX	8
-#define SM8250_MX_AO	9
-
-/* SM8350 Power Domain Indexes */
-#define SM8350_CX	0
-#define SM8350_CX_AO	1
-#define SM8350_EBI	2
-#define SM8350_GFX	3
-#define SM8350_LCX	4
-#define SM8350_LMX	5
-#define SM8350_MMCX	6
-#define SM8350_MMCX_AO	7
-#define SM8350_MX	8
-#define SM8350_MX_AO	9
-#define SM8350_MXC	10
-#define SM8350_MXC_AO	11
-#define SM8350_MSS	12
-
-/* SM8450 Power Domain Indexes */
-#define SM8450_CX	0
-#define SM8450_CX_AO	1
-#define SM8450_EBI	2
-#define SM8450_GFX	3
-#define SM8450_LCX	4
-#define SM8450_LMX	5
-#define SM8450_MMCX	6
-#define SM8450_MMCX_AO	7
-#define SM8450_MX	8
-#define SM8450_MX_AO	9
-#define SM8450_MXC	10
-#define SM8450_MXC_AO	11
-#define SM8450_MSS	12
-
-/* SM8550 Power Domain Indexes */
-#define SM8550_CX	0
-#define SM8550_CX_AO	1
-#define SM8550_EBI	2
-#define SM8550_GFX	3
-#define SM8550_LCX	4
-#define SM8550_LMX	5
-#define SM8550_MMCX	6
-#define SM8550_MMCX_AO	7
-#define SM8550_MX	8
-#define SM8550_MX_AO	9
-#define SM8550_MXC	10
-#define SM8550_MXC_AO	11
-#define SM8550_MSS	12
-#define SM8550_NSP	13
-
 /* QDU1000/QRU1000 Power Domain Indexes */
 #define QDU1000_EBI	0
 #define QDU1000_MSS	1

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20251211-rpmhpd-drop-f0294c41256b

Best regards,
--  
With best wishes
Dmitry

