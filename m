Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984748;
	b=38mHnOAmpCClS5qpYk8A0K/n3eClCQNqssFKHLo0dsdIVlTvZOa6+/Y0JelNN4y2GJ9K
	 7BSU7PSwLKimxbp8iT1kkjlPSfzV3+NXxUip7mLoDxtuVHz7xy1xDRd7xA9C3LWyrfunr
	 XN3LYFY351G+i1o/5BxR4KKip+5IBI/HWIOzCzT9aeuMUxFNl5VJwWi8cXHT4gLVgzbpi
	 H3TiyKXVcX6q/znhwCpKOdPSawBgT4S4JoeBTvITWDfG82HI5YDEznnTma6Up5s8R3A54
	 NrId5oYilCS3ZsObqnrD5P/hThbrN/A1x+1TVSscg79PJwoD/2D2K/7hIyJTMmltf2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
	b=bT/R5Jf6vjgG2yNin3+EB6OQXatkGGQREgSW/k0FPbEapqVNwKpZf08XTwggZMQEKH6N
	 g0U7kBqVYohtkeIHMck7TdBD1znhUXejVFQpVfFxoQ/Est+8twHKoqDCTaFHU7jWNYXCi
	 3WU2c/0LkUtWPoyC+Yuvp78y02zzggl84eI4cO9vIjRdCTAwoAzukN/RSZzITJ++vm4c4
	 cxhoJ1AAyJT1dUandu1wpk/w3qBD1orDlrR5oT9OhGnjs2WWj7hKZg3j0uaT8bsAcTg3t
	 imU0N6/FGiN+JWFptS/PnGOVdzv2w/JF7EJyy4hF0f+WWDcpNes7yY7BRrF0PLGcH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAPKwxGi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8AF606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZogqjho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iAPKwxGi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pC3n2380305
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=hIBTL6fZHAzvmxwH6LoXQE
	XQxWRb3mCfkbGAXRcV/Qg=; b=aZogqjhoZ0DwR2fYwSCNmVZiSaC69qml23sRrh
	pHxA3B+Tx59TwWZMsIf28HUFZVe2lZqX5AU9ftOPgrzti2CS3qpQM5yMID2epls3
	jRFojsD0Y44aAzfCAJiSbv6PBLuRbkar/SDi+q1o5Q5dpaN9miuOkkZ8eGog/jcM
	iWpxDMe+CZpFDXtAq1Yo5e32fRKgYo8doNWJPWdIAU5hak8HF80OBHWMIDc5qONW
	I8hgJIsMshlfWJGCc6TLFNzOm11L0vRI3JpY1yJh7uS6luj4tUyP8roMeZ3+Qj9Q
	30zYuk1vAp25zQ6jwMRgqMMD4XY6HAV7wPOPD5WsWUk7jHjA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9ya6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:25:46 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921db6a09fdso877386d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984746; x=1797589546; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=iAPKwxGiFWfzoNOqA8iYHmaiSjukVpm9oqsojjrofEB8kAbULMgKJ+9/wQ6m7z+zVb
         fkAmIVqF1of9kwEDxjkwGEjZ0IkARcAZqUfEqGJqPkeTTucVDrVA7tiuEqxpB3zblUx0
         N7S20HEHEep0O7U4qlXk/p6AVLXzFHur6L6Y5TS6/g+Yn+X3Qi6Sml0HjlbORyUhdMEi
         krN+KsQR2baaNuG1eYFgsEv+aMnwyZFDwkw4gqGRQyH1/WOP6QksXbDag0Ysfp2ugYkm
         W/MzXREvkgoNDkbDjwgZFDX4MRHWLN11ZgeRgt8/sYQVbc7XDKuMK2Xt2FCoU2Ldr34a
         X8Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984746; x=1797589546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hIBTL6fZHAzvmxwH6LoXQEXQxWRb3mCfkbGAXRcV/Qg=;
        b=X7rZyn82w/fbsY3RKDgTfADu0gYPpZnerNTORq9thwRCG2uj6Rtw0TNIM4phri/DaV
         ZAVCpEkLAOrY3jku9eWEdtV4CDlZeHbwh0t2SianjOxgFFCotYml3GkzHh1b1Xl/5tvq
         Gdm/7PrX89LZUQydoTKQHg6uMzt995RQTaz7+9ZISZRJt1Y9Q0SMAhOhWXjB8u7pflUN
         ck7zYWyPUo9DFZQ4JUCjJs1Qk1NaGBqkjN+tLeDIw4IO+PLMxAI+2P6An6fEcvrIyR2E
         zq7W7ke21496FrtqurG9k3DmZv7OpCbIxjAQy+2xx6/K+CmvP9EO0nJkgGr2Dwd8C5dr
         M1GA==
X-Forwarded-Encrypted: i=1; AL+hErFVh5xFJq0AEXdpeDDXGZIcB1GQEi+onAHGeIRvAyiUY1XkJfPAFEVTSjLdu3vj0FzY1jyRhBsqV+GkrHrg@vger.kernel.org
X-Gm-Message-State: AB4q+uFwLm7uJ4nwmpiMOzwk8EjCDMw61mxGqTQd9jk6YIqTs2HMO+lQ
	XO1cLtqsZ6T50hLzrS55WMe7VCUrFZEbpWoj2U6eZrMD2FQj92EDiMZjl36CzsxeYkPhUA+8/SS
	Ah/UIiEBVfwaJjjIomRV3Jidr+94A+awitAckEZ8JiCO71T33nfsItIpSbnqeJxYNb8yk
X-Gm-Gg: AZFdTZdgi1PjYVLtnW1Es8Jy7m3/tdTNuapkJRChk2G0pU8lHkX4Ayf5r7bPkJKu6uT
	wGf7nKohoeqT2bVz6PN01YYgFGHp6l3FsBjOtpZCW68Yvl87rT3EGzATMqD88iVUj++uUdJBWhY
	5x8TsleIkMNqMOmX6YeZ8nO+32nYAEQuH+4raImy9sRdqrFGzO+A+Souwy4JuPHvKkArE83zQbI
	JSXf/fL/sVEHZwLFSPNs9xfw/QjHdge6W/lrtA+aDbV+2Cr72g81lGOj7aAC9IkVHmmBlK6tFEZ
	AhsGzA2L6iTmn8rqRDuuWGxZl019ZOFJH7ivw11Iza2AQSN+rAWR3AIyjFFBsBn4fz2pZD1busq
	mxSWaI1rXX7aG1qcvz9Z7WmFFUTG5rI3u5DqGdSQmw6hhRKzIJfDsLNoOoOWCblI1o8yxR2mRws
	myrWChDtA=
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283646d6.3.1796984745610;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
X-Received: by 2002:ad4:5de6:0:b0:921:d284:4340 with SMTP id 6a1803df08f44-923e52c60a8mr38283146d6.3.1796984745095;
        Fri, 11 Dec 2026 02:25:45 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:44 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH 0/2] RPMH regulator support for PM6450
Date: Fri, 11 Dec 2026 11:25:39 +0100
Message-Id: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKPPG2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3ZL8gsxk3YJcMxNTA13z5GTzVHPT5KQUwzQloJaCotS0zAqwcdG
 xtbUAwAKViF4AAAA=
X-Change-ID: 20261211-topic-pm6450-7cc7e75cbd1f
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=614;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=Z32nCjS7TcDbqDqqhhumWZ9d35rNCrTd6IAgGgtvHKs=;
 b=Q5a0AiIrOaiT//JTaiTs5VqDsWR6kqfmwwxCH4tZEIIeFt4FsWyNNnnhyjIe/Wo0WxqDWz4b8
 DjGF/dNsIKuCRM2rwOs5RTQ57ZndtosdTq9ZExqI9CMgkDHmBze8Fxu
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX85QEoQVOuRSZ
 E9H3GHeZi77L8g4VRerSXDTEGReYlkU8T+owEX88ewHOtoqACnmKZ6QyxWHmD+E0ithhkSaxJU1
 1VLMRnynviod7IGyvsTyQjmZHj+sN6k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX9wfCgrxr/t/8
 Pfe1+Dc32yKu+NPlshybkJ1/5tC3ltJLXrbS8C15umkJiV/xIF8kzfq+VfkLxoNH/a5VNrxfht+
 H1oRBdxS+meZygVMw/N0TlvxW+vk/BPX9SASj2mgVwpx56gjCInM4gxcS6KnLXC8NTlyH0dwiFP
 vDuMGwdM1HBKTY5kqnYuGraK6tUXzBG8KS8uikEnaZ+KG8whIbcKrOUqHLyctbBc6U33O0194za
 NQBu+CH+2yvx1TDTPS6L946EPhggiPG0tUfYlIcFlZGWfj4sT24Fl2j1wx91eN36mMad96IooDF
 OS14LbyRzDYzV8cO4Nx9Sr9X3YqZgbNpOm39/i9/I1jBkrXRBbMsfj8gCkOY8yCMc+Z9K16WzUG
 9nv4barFFJtSwHXzfnp71/lX2WBRHzt79o4ETVHkRa3qBxrrsFPQwikzWzU4DGzPG+wgzQQ4uuH
 yZmhgIo9cuZ6nX0z4jA==
X-Proofpoint-ORIG-GUID: 9vbYSIVIts9Wx5gRY4j6hfDeiznS6PFh
X-Proofpoint-GUID: 9vbYSIVIts9Wx5gRY4j6hfDeiznS6PFh
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bcfaa cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=8XeYG28C-4iSAZ2U9e4A:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

Compile-tested only, validated against the datasheets.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (2):
      regulator: dt-bindings: qcom,rpmh: Add PM6450
      regulator: qcom-rpmh: Add PM6450 support

 .../bindings/regulator/qcom,rpmh-regulator.yaml    | 25 ++++++++++++
 drivers/regulator/qcom-rpmh-regulator.c            | 45 ++++++++++++++++++++++
 2 files changed, 70 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-topic-pm6450-7cc7e75cbd1f

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

