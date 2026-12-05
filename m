Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430128;
	b=kbFiSN61ew9S9yDEQbDzU/SM8lhMstyxEGzh1wicXARt2AdwsUZWpJDZOJCfGUe+bQI4
	 6QypgBPN693j3WsANcFhsQ5eLsIjHYxOQ/q3tQJ1usOBqXYiR3m6grNEIkr4UOnsR7ok6
	 +hPc3QNmBkq/ooKAFgQiPSMwjkMtei2UgZOd+JRWPeMkdhML7nXHN9H+eUur+h8mFCpf4
	 EIieApHUaA9c1hHqhZWHs9a1CCbIDGwK30rbAVzGRSgoTpJUDN3dgHSAvzK7xjcUz+sim
	 RPwveDk/6c2NOCZQydXkoQZUGvbvZ9BkyW4xAjpjmMrKi4pM/SLfe1zYiG9vXG8LJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
	b=bGXw/H04PZQVhHxK7m+T36phFSnMSYykNblNSFwR5LSwlHvpAUnaw/kne/hlkNVqoyY/
	 TjW3PQqPP2K8OUkBGUrv4R24CrUlEwJnhz31e6v7N07rgZAdBtolhw+JXQ9DryyyYybCn
	 UWCdKH4DByhkQIodUps25N6DVjwcTkwU5QjTu5IQCbkuDiKGK7C+gRWUNIzEB0lmRChFQ
	 h27QwIWOOu3G5lYiFop57qaOGTx2sQ6AG+eEky8II40ghA/WzEcOvfRUqXbdhigJnfFMc
	 FYmRnYb4SU/Nq31PG8KZrslPi9pZWxxJu7YGty7NH4ZtAVvVZsN563o5HR1+fLcRs/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76B4606A32C
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 00:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tcwa2TZ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCcWLUi9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ld7cW2339137
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 00:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/Pp
	aMsb+ArY=; b=Tcwa2TZ1OwHmsTO+2TZMitmAGKxrcaX0YnHaOsGp0/G+CQ5tOBq
	Ru5QKi2tLWkPpBYHbXu1L5tqn5k0ZGqzob4NwTTPTw3lm1hhJ/sqc/9N1OZoqKYb
	nflJdKaGKUdISsbZf9wsX7bpPYA15U6Zb3mAYW6FrAKeJ4ZGRaEANSFvIpVlKrwg
	HHf0BEXG6ODajhQ5i5SAm9P7ZrXVXIkGpOpWmpDXw7Hk+3miKMARsh8RDz2Q6FcQ
	zeSkhKhitFeiGIjZV9Sqgn+TlG1AQfAFnaqszKglzgn7zwlWncqHwaiNugxQZXd3
	cz2Vau37m2BQB6FFcApHVzSVqtn3Nm1h0zg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3twgpqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 00:22:06 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso2719426eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 16:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430126; x=1797034926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=ZCcWLUi9j6IPOX9mA4ws8xXlCO9CEIh2ZoYVeSyO/NrTnMrWdk9i+nwpPiXfMx4fbi
         pMFpPV0Os96JXgKvgnIFZ6k+FU6r4bJ/aaWreg0BMApbFhhmblgobHCJblOVx9FIQAYr
         dpB4Go2yZ+TvG7pY/45ytLSCMP2wSKuhdQtarfJSHDR3eljruZN7z9jIJYU+vWgsHij4
         LytOn3i8W7P9NxUCJLtJx8HuGWxPLkSJaZ30cNWDn6Lx5rn+AUdGGHZ3ro6ovMCeOIz4
         slkoB34xXTmjADYsSAwxs15ic+9GR1PbIuerC2OYnIn45BvoCXqlwpZ3n22GVqSR8y3a
         htjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430126; x=1797034926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/LwRpu2qVHVOSfm6uRGS4YtS7NNi5Ops/PpaMsb+ArY=;
        b=Uz8HXB+qCtY3m7g/CgpnPdNWHAutisN3KlVEFH9LTM2ppUM+d85EnZrwFirjXXrIzt
         cbfdLmh0KIbOYMGawwGTRSKdPohTd9nwBuvhC59KVY4+2iz887mdpGpnOLC79X48QYRQ
         +6pURrf4Dq50SrvPiRg8Jjdzc4z6JSvRmWso+EFX0a9rSnKFwKGhagIlNfKI4U1b1NXf
         Bd0V5Befu69VJunIjGEd6+hNjqtjuWX8pAIaZq0AJ39S5NZA9N25A3RQEM7EC0VDhBzb
         mRIEWnuE4/Bt0l/VGIezi+FWLpnbuoj0l0+7VzWp0cjtSxrJeVSFGwNfmI4Z0IYe4yxE
         yGjg==
X-Gm-Message-State: AB4q+uE4ORDRHb1CEFyIGSGgcdhx5xkWzdyskZ6T00UZQIeYkz514Vja
	RQsMcEQR2L+Q1NtufsDHrGOpqpaAhB7fbPjO9xIo0lrDR4XfQfs9T8cvguDVvokNKCNE1ozFvHq
	7jPxBULcWyDRpebjSy7ars3eBlKNjsfn70l6oAUP9kCfbZamXmrmwfPoze7gKhLQifFki4WlE0E
	eb
X-Gm-Gg: AZFdTZcPOb3VaBeDuX31dTft8ex5TbwzZGYTNTn5lITxuAOfSKh+89tI3z7oljfKbcY
	5yDNJijk7cH/XC0SjVpI03upXMCgG1O0ZatutSVnQ7ITF8WJRpsi9sgZR+nRoJFkeVsnijGpe+Y
	8t+V8E9T0ZpZ0/790Mg2ZKGSoZjKvC7QxZUSm0OAPj+OVX3LeJVUlXw1VOuq3Ruuv+aWDbEUcmj
	LXUz+I6bkT1X3ZpAZYes2+8qN0qK5DqP+BMKMmuSYoJyd7TNt5u+UFupK5tnpIJRs5h/4g98V3s
	7/683ZThiUrj6FEF5GVsroRA1nPeEn1gRCGme+SINm5sxlnNgj+iCgLrNCnDeLniTifvdVSSxP2
	Xi9+YwH3spCEXH8GB0tYVVqIMG/dCycoIaWl9lDnGiADiUC4DVMD6b4IOMjXX+C/q6iSiLRffNH
	MV
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045255eec.3.1796430126087;
        Fri, 04 Dec 2026 16:22:06 -0800 (PST)
X-Received: by 2002:a05:7301:618b:20b0:387:4ec4:82ab with SMTP id 5a478bee46e88-38751fc2c36mr3045227eec.3.1796430125444;
        Fri, 04 Dec 2026 16:22:05 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:04 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 05:51:48 +0530
Message-Id: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R+yWitRX c=1 sm=1 tr=0 ts=6b13592f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=-G20AFQS6myY4aoz9Y0A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: vZo6Ej1doJOP2jHuRoeFUeC4ZiXVS0DM
X-Proofpoint-GUID: vZo6Ej1doJOP2jHuRoeFUeC4ZiXVS0DM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX9z1iEKycQPh6
 eED5/1yahU3cmBMRzbOUtZ2HeI7hCHdgb9yViy5wnpZnJ+LgdrEmTYqTjhFkBFsSMPkgA7wMi6e
 iMP1RNbfj4ILq+qM3rKEQn6yopkLcgqHpCQ2/buL26YczrS05YsL/8l3sWsSl1XANHBUXJocP3p
 b+O1hkkRnhd44CbAt4PVVvbMoCndXl/wcstA1+kt/8EfzxFV3yWuatdnthVH0hkmBHIP28dR0Rs
 JLib9P5PGDCq6bR8mv12mjQ0Mfbvu0hAJbXLOhwZy3/L5+gDkBgrJ4K3lDKOusv7KQ2XEEMR2Dy
 jWZX6ors6rNZPCBb9u9CFW2fCAZCIxb25paOR/GKlBAH+7pW+cDSubrxY6JK73gAi8o0j08zZHr
 hct5OA4+CN83UCFaXf1JhxduZpwyprp0mioj9KcFFdTpdw5bn+CA//zUig9kS7MNZ+rShRTF9mw
 JWuZFEqNmOjxOEkvUNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX0Iz9RB1Q4PLK
 /4HRg8J1f6LFg+0frIiYK+VulWdL0xx17SaP8qyYMzeQ5F+jGbEkMzSWNDVqvSOC9b2l8NiDkpX
 Ooi0YmvA5gbQUuJ9x110+ZwArbHHh8M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050001

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains:

  - "power": controls the SDCC rail. The driver requests power state
    transitions via pm_runtime_resume_and_get() / pm_runtime_put_sync()
    on the domain device, which are forwarded to firmware as SCMI
    power-state messages.

  - "perf": the SCMI perf domain driver dynamically registers the
    supported clock frequencies as OPPs by querying firmware at probe
    time. Clock rate selection uses dev_pm_opp_find_freq_floor() and
    dev_pm_opp_set_opp() on this domain.

Patch 1 adds the Device Tree binding for the new "qcom,nord-sdhci"
compatible string, documenting the two power-domain properties and the
absence of clock, interconnect, reset, and regulator entries.

Patch 2 introduces the firmware-managed variant in the driver. A new
sdhci_msm_fw_v5_var descriptor is added with its pd_data populated;
probe detects this and selects firmware-specific platform data and ops.
The new ops implement clock rate selection through the perf domain OPP
path and route suspend/resume through SCMI power-state transitions
rather than local clock and regulator management.

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  89 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 192 +++++++++++++++++-
 2 files changed, 275 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

