Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219205;
	b=UfDKA+6MCBQ9HcKmrDHJnoHKcIkTCDUliLHDgB229zWsxAaHStlmM4TIr4Yu1O7Tfq0A
	 j3np74E5J87j4MBP/v19kzMX/XDqik3CRZTVDtHWKLebZgWM/cN7oc9ugGKa5sbZe5aJD
	 ci0LDlCWrPnslSRV48/Z+AfyNrjYTtWUSagk5L0bO7HFk30sto2HjCmNi+vTVadRhFT8X
	 kv6Md/D0yyC1w4IGB0Es/cV+DOlNG/dmiHIO/zaO1riwgkh6CFw29sL2yOJEEevpuJHP3
	 jttB2XZQ1Y8q2uXimyS0PI9AHXXjiKY7tQNAOx3tvCW1dojNlBphN8djOaZ3rRfX2wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
	b=cjkir4HIOSrSgp9oqfevhIZnrmMk7F4axbnwFtwccyiW4YeV8Jq119OmahobScH4Kx1Y
	 PDy8MNIn8mubBqBFzn+DTqbqWo8fABCA4Yl0FVxekViC4thphhfY20CZYpeL7SLmjrU5o
	 EwxdyVkhfIZQ9Q2hWpTmYnYkzRsgSA/f8K5rcLCUEcfYfhG3pExMF/vb8R+sJn0RV/BUW
	 y3u7h8QnkRWf3X3qHz97ZfVv1wK5sGREgsLzTdEAj2H3xRbV0DNfU1WnCYl63SQVrjd5j
	 jNpf4pqNWHe63Od7wnfMre833oH/kso0V2A3pZKDqm1RZxSw88NGYJpr2zdAUBhiDRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnwS3Vc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWhQHBic;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB3B606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RmnwS3Vc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWhQHBic
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CC5sZ3684826
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:46:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY9
	0ZFrVuBM=; b=RmnwS3Vcyr2TXLn8WCzUf9AiAod6Hd4aSF0XIQf3SPSIBRe0yvH
	8wDKsS4mMw0j2BZI85K8WdpzMH9PQGERRV+NEuPasXLjS47l9WtuheYojXGMCWbm
	55hoK5u3T+jEu+bzhJQeebJkPOvvK01NeNPj9vzw+w/t6gmnurwaNl7+7vYLQgTn
	RU8Y9d5wlzxDJNfl42kbf7ToIORETzaB2vvcw+/400A5sBZcptWGlvuKOzKzisss
	u3s7O0r0cliszdZNx9WKTkTglOFZgoatjtyh0oywS1f7OEx6oM0FbrDxa4NRD9bZ
	NmES+by11nBUEFlrJHxfrkUZBWmCtM+3e1g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1btr1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:46:43 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921161ab1a2so2094926d6.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219203; x=1796824003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
        b=PWhQHBicqDzQd8HspcuNmIQTuUizWo0qEDhdDn2IBAk0Tz/dZ6v5a9hZshUGKhE3Gs
         MGT9YVPYHdjTz8V8WoVQL6B1syWmholKKA1R8VXFVDBu62HspSH1ZGvRRvWoUBjEv9po
         fgZuqniNQnyGVQ30IO7sOfVMWls+JKTeQ2URo7i3iqZeXoP/s3byXmv3ZLi8gy4OqCAn
         1b24z8KQYQUs/4ShmVCzHELnCz1ySU5dGbyOapVCv6SAQBfcetnHW7SUGQ8CAo+ol3Bx
         vWxiw8ciJOm6TBHPyPgC9P+UWr5MnYyXXPr/BNjgi7bzE4IBkd6MheMOmdW/PXRqx1I/
         LwLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219203; x=1796824003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIBvQitjuaOK56e4fCv92hTulTmoH4xrfY90ZFrVuBM=;
        b=xmpbjIKYM8STBlJVWhegYx5Q7Txqh5e4qTadyGktvjJHANNllqw/0mKbqJsEWHIwru
         E/v2O9HNwZFGur3YH/GddOQRE0QDY1gP07Bna1oudRgk9im31xcve5QAnetKqoKBqgQE
         MpRs9xRgY/wTrG9qxSoQLXX9LEwHvENd3e5qoIrEGHTHQm7IV2d65p5fLGkrGyeshUJ7
         Oeaoh+tIlMjJrHh0Zfpzg0c84QayVHBr4N0XEFepb1CIU5MquoWnFtaINOjoqBQBO2WZ
         vGP0ZSh+7DDZ/5RV10h6sA9AMVmDFNGkq+6w+ZL0lA/WmiqIalPngp/tEgSlSmJe29ji
         eB2Q==
X-Gm-Message-State: APuU4Z+V9BlJhfgrApowlqrBKzZvdeL5unVgqw6ZP3pZ380gZQ17zEfM
	9NpPRFAXkSvttsMDt5wyZhKFLjN99Y/phzxmOLARXlEuC9MJEP2N6dDK5hMdB2xUCLnAjEfg07O
	zV/riQLx1ynsAKSrvj74lGSj6bInZutrD4GUSA1hKxPqBp3d/odopZq9hxQnDQYsTmajO
X-Gm-Gg: AZFdTZc0/gS4W99eICHHxm85qekdj7dhs3GbidDhsDX1HecE/okJ22LyQERrg90TMv/
	OInbc95cvhG+o21GuC6BuEnRZSMASjgu4OLME+pyixCnzxxSypxjrINFLZYm6rvjFRq5GeLHd2f
	d9wwqj9bNb54iiTBR2odixz6Sca3G73WsMI/n09lS4s6852F/HcVKmrxcI0Ghtr2Xh/NFnFY2OB
	6M8PNeSWuPZksadera6/BuTCrLTvtotkhc5KVsOrJN146K0tfabJ/DP66P6GSKfrUT8N/JCQZj2
	HgKRdg4wSHgwKE95nb5rfcSN0JLMVPxWq/hsoFLadR0aPNwHOn1IL5XkdTEHrqtoERJ8a8T+M9o
	5rocToqx2nO1OwwymW6lui5cdY5ah1FDbrnhBDbIxDoFLDC1lzxz38V2z3vmSJNXMgMJbzVxwQ3
	LeorgXSh+iFLeaaK7vLt7XTlON2Y3D2cuZzmBh46BeG0Shdtg+reIGbyY=
X-Received: by 2002:a05:6214:2dc4:b0:921:3475:4bf2 with SMTP id 6a1803df08f44-92134b9d275mr732188126d6.25.1796219202484;
        Wed, 02 Dec 2026 05:46:42 -0800 (PST)
X-Received: by 2002:a05:6214:2dc4:b0:921:3475:4bf2 with SMTP id 6a1803df08f44-92134b9d275mr732187676d6.25.1796219201838;
        Wed, 02 Dec 2026 05:46:41 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9217fcf5b5csm195957216d6.16.2026.12.02.05.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:46:41 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v2 0/2] dt-bindings: qcom: Add Seca SCM and QUP wrapper compatibles
Date: Wed,  2 Dec 2026 19:16:32 +0530
Message-ID: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: GYW7E5BtiEBLF7tBHaD0zhhF5tW84mMK
X-Proofpoint-ORIG-GUID: GYW7E5BtiEBLF7tBHaD0zhhF5tW84mMK
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b102143 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX1EEKowUb0gTr
 EdgpEmqRUbCpDGWTb5n4i/fcvMRB6XX5h9CjEMxRwK+sFNpFVjhTzMGMOCwjrx+7vPdCLnneBaN
 A7tpsrpvbjhCTl/x+amqTYPeU+aMa5LH6SiEeUqKPb1a2O8L5665LvxPRfBT9qUXXCI+9TiojvQ
 JRRne7VmHHBM5KsONnQ5rgCvrdXRh9IoK5+Z7cR4kLhMY/iAY2QIL6rgx6NEVoRT+i/V0s6jvsy
 uzZGzgY+IB8aLSiCU0gtH4nkNcskFaMybJZY8kJDnLnGo9hQBTE/o3+Cvg95uYdAfZYZqGC4ixw
 OHxEFODnc6nJbsPyDK5mIye9HGlyuQ0fdpsb5PT1B7c5SX57pohXPZnY+3BUulveJSoYd/g6Bo1
 GPTd2kGaehPYgBrhKE+bjfsBCZSh+A18F4yYXCsAtyBNI9Ad/l717gBqDAuekF0lTSNs7cj0MUG
 92G4e8iaz9fiS5XAhGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfXyAGC3ZWqK9ZW
 JAXC8raI3xK8Tn728RPVPf9oYjIbvPym6uZfo3qUuwYbLGBOU1aGV8euMJzHFd+rwd5Di49abDw
 9EfaksstgFlVT+sqyZslBy0d8mBQ8Hw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054

Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
several peripherals (clocks, regulators, PHYs, resets) are managed by
firmware and exposed to Linux over SCMI. Those firmware-managed
controllers use qcom,secaau-* compatibles, while blocks managed by
Linux use qcom,seca-*.

Document the SCM and the firmware-managed GENI QUP wrapper on Seca.

The Seca SoC device tree using these compatibles will be posted
separately, once the bindings are in place.

Changes in v2:
- Send the SCM and QUP wrapper patches together (Krzysztof)
- qup: fold the new compatibles into enums with the SA8797P entries
  (Krzysztof, Sashiko), and explain the qcom,secaau- prefix
- scm: use the qcom,scm subject prefix

v1: https://lore.kernel.org/r/80dec38b30da490c8c7a2d0e9c03c9acaae0b8ad.1795517637.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Yadu M G (2):
  dt-bindings: firmware: qcom,scm: Document SCM on Seca SoC
  dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

