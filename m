Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678850;
	b=G5iO4MzuAdyss5N79nlxbz9QqhPupkAZhPAIxRKjTG0TS5g2/owO4vL6S5lRgCJT8W9L
	 ezXT1hm7brD83qssXlWz+joiN7mpI925WKGUA0EnID+iruvIlWKQ6Y5XS8k/ZIlkcTKko
	 a1IYI2yuuXWbGaEguGbO1rzxifMOTRFYzTiLjWi3fGX939a/FeTLo8l0NuxDNxL15akI0
	 WYfx1PHq+eiFr/p9NaEbx09LJOCiZ4wbCTe/OD6Bc8aT2gx9Zbr37qdOZu8lyGnFSTNmX
	 nx5pis2rKuhkKj6F8VwThg+jE6iao3XG1GkrlrEsmzzThaTiXONqLX50DOjSuEftDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=sGUMY/bu0xWpbsZOzC5Xdnz1+AyKECiF70lff3nUIVsUhR/fwW2SBR8ifStmniEvLDGx
	 f6njcShmGBCGDz1riAl4S6Pu4FNSX7C5F1ba9aFsr1SdG7z2J5PaT5SLzOI17Y0b3byrQ
	 0fyEXZkUFsolWLsNEdnG1tQ2opbNc8w79FtW7plTaAYoMQwYTNoBCEbFTHAS2nTy2ISF+
	 PMWrBpEHcfvROO+LkDPH8KtfSuGHreydCAz9coDDfyfnUneaKTqRAPxPNLGC2Yp+eo6IF
	 0je2Zvz+GF+joW8ue2Rbm6s7w988y73Uyo7zupUH91KvKMKoYmHA2H5zatwxEU1yH/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0446C606A682
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0446C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CcVW6zfa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBbr6TLE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ujA71582351
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=CcVW6zfaW+eergjW
	8WmZ7lUc9HKJ4eiMBfdJAkU6elxjmurED93eETUWQusssfA/XzMh6cl9X7bhXOw0
	FmspKG/u218tTrBALZeBSXu3Oa5RxE6Hf9fvEJ5ThDaONZ/6c0e8Cbmt+m7J45KU
	xXG4bRR/BQzYnqPn8DANCG7zi3UEWAePzCpRehnwVQ/yC/jRcX3h9IPAH30sJUKR
	bw+xAqxYAD4gTxDaUuryAZ1VGI69Eb5zJHZ4Qu+YDmo77nr0WArfT21VLb18mQYw
	2ncnmFWYJc35FonoiiDRkxwQWLikTfrWVZLvqZYaYwIVTcj14wNAjYWT8QmOcj1/
	6c/6QA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyguwe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:14:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so322154385a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678847; x=1798283647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=fBbr6TLEbK/NOQHWK6m1wht/PjvWGvJNZiRZlPfAQu+7FEJd4M+04P9jnsu77pyzjO
         EFY0QFsVtSPpVR+vVQmzH1Nh4CKcBoeb0H7Y/k5NukRhdlqhnAX4xDiHtrMreFBFZMf2
         dQZrFroUo3fneLxQk1DB6/cWr1fRaCgSRCiWdcVUR/T/PweLz/9MKjbWB0l1TkljnNOm
         y6oer9q1REZK2SkjkmaeOB5YLItCogiBTgHQJy+M/GqeNwzjliWP6144XZbk/353iLhj
         ORo/WzflJHSaIErzV/5tptR8oMOfx+trovn51Q9Jp+CcpfECa3v2TIytmg58w2UaYSuR
         I0Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678847; x=1798283647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=CCbrBV6qYvLtIkO6Vb5WMPnCAOZKR7qckuO8a9R+YPCTz2TdfRFPvKx07ItOx3/FFK
         7xLpqXX7zguciCcw/xMl4UcQBaQJ4XxpiCMzlASl8Q/RDTys+3eJdy0I1IYAm0KAnc2R
         Maw69ZsTmE+3PQwLH9yS92eYxK+tJV4lIi0hBRw4BBCbm6Vmn29aUDR7xJxxyftICmzV
         1e6rk/0HUKA1aWBPKJqVfMMXsFMxDqWlypV7TlAhAg4serQWl30L6ivJ2ybxH38J/I8W
         Aku3ayuRWfTg4odQKrCkJDb+I8H+qQ5lHk8IsZNReQG9TTJenBR5BYw+9jXH4Na5IfRm
         54CA==
X-Gm-Message-State: AB4q+uHvHYbrRIX3/HYjLXnkkL+sZkAi9+WCNUa0TlVizJbCrIbvGZ1f
	En+qdxAJFc10BaprAfhqGBG5awDwejforKwQGg3HeJRwjsQJ4XL3VYChz70p1WWbazUnhYovWrt
	uEhbiBfZCUNjulwFOkczGvxBJE6XO71gunTZsURGRBNmblWKpF/Z/oFy7gwTqRqN0lLdg
X-Gm-Gg: AZFdTZf8qfIG14gky/dHy3PM/qwe2RuJ+/Ug2rPoCHy75njoYPDGdobvuOFyCzyYR5E
	1cMKO8Ikh2y/MiQGq6VsMrTeYopc7DE3yczY8gzTO2XFDdH3PoWyH5KjtlwVq9nFmQVp0EHXAVJ
	Kb/AfsP98J9mVwdLQ8XixsFrdnBa9UNhKYC39VHc2OB/BelyxxzrZOwswDu+KrxXLT/xK1t4L5W
	ViHbOvHh3FgnecBBSitXH1jAKqTL1kSar9+IrQo4C/XVdZPd+juKdFFG+7Xbo66Zwo0NDPsmVyJ
	8KWva6OeNDumqFTGFAj1tGQmI+JLCZw5xBuWez4LSjE9/GOY8iXBlEv8LPDvGs8SpD6lYUCCtIO
	XWFmj9uEA/4NYaC+Jxw1D/05f2MkHMDVRe2pifJLVo0NTAyi26Xpucd0izlPvASlQVXSrXViDJO
	fKoKoihMX7IBUp+tjd7zz9pG3YJw2xfkXYw5GHakQ/Lyt62SRXj1WASFh2WfaaWNg3yuPpI45X
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158257885a.79.1797678847297;
        Sat, 19 Dec 2026 03:14:07 -0800 (PST)
X-Received: by 2002:a05:620a:5409:10b0:949:3066:5551 with SMTP id af79cd13be357-951de27d35emr158253585a.79.1797678846739;
        Sat, 19 Dec 2026 03:14:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:56 +0200
Subject: [PATCH v2 1/9] media: dt-bindings: qcom,msm8996-venus: allow an
 OPP table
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
Message-Id: <20261219-fix-8996-venus-v2-1-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb11xdY0seND+EHbXU0aUlHm3jaeMRI1+j45
 UKxeXcEPY2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1WjXB/92Sl11aDplqaCIE+bEw8NQ2vPMMQ3agoq8jq6pB9xcuP1KJdhmAeo40C9toCDcQqnbatq
 g31OFczBNS2Rf0xIE0m7aDvSKwANtc2oYTYSeZB5VP3wJ5kt6esW1dAlB2FYVCNrIAJk9vsW2cw
 8bAjND2dys6ovGfltlL8G6SrWUG+94dScW5mkCEe9zvmgqoyKcEMWKdlc6pidzZfE9BDtOfsbQL
 pRZwL3z+IPV6MvTdBOmttZJreKzNC4cQz4u7vMFkG0bfx8CgbZiCDV6mprZ7Xb/x7fsaByp6eyB
 iyeZalBdU/fxu7ysSSZXicQ6WA1S4A+UJSJ8Z7TN57cfjOQa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyXtW9yHdoZwl
 AA5+cMbZVqK+6ZYrpPCWA+5WF6nlXk4MlyoOLwKUGsOqq7NXNPdoqywxp+haqGVcpqUv9+MfmSI
 0pB4l/a9EfFj9vW4J50mTGM86kRPLjE=
X-Proofpoint-GUID: SzFejI26jsRV87-g2RfCwMtVBuNddUPl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwLWOTYZxbZTs
 OnUJJv/O2dcxLtnXw2fcZ+W4aZgebV1meSIsjyR3so2W2pu9lr3UlNzZm256aiyp3x3zb4gZfdP
 tV4czUKXAhdGojwpy2041TjY2c0QxPYOBQfyKtyaWjdA+IrBfYAqWGEro8VAFR+pNd+81sKaIBD
 aEMBgErEYkUlfgriRgF1XiWFiAXCx0rac12HupC4BKNO0Yw+kWz43BEYeU1fpIdEH2wk8dA7xn7
 iwHK/0aXBX1sW6h2fQqkazbmHkbye/SHTez7e9YOalaXb7u6TOWCPFYAUwi7G7+Emv+5h+iGby3
 yaodj0S0WDHe2LJGuQLnuSKgwwGJjVmK7I5+3nXdgwLlJJspIv3VQkbg4W5ZPcZOqP2hs3PxXMZ
 eHdCHfyy+2WgVUU+0Ob5gJ/1+dLYeqHbI7/UIEjDesTcAhzsi5N+oGQRUXqjGuZLC+fqdm6r0fB
 e0hrKRnMaypY4MzO8bg==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b2666ff cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: SzFejI26jsRV87-g2RfCwMtVBuNddUPl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190044

The venus core clock rate on MSM8996 needs a matching voltage corner on
the CX rail. Allow an operating-points-v2 table, as the bindings of the
later venus generations already do, so that the core clock rates can be
mapped to CX corners.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
index 389b545c9631..84a8cde0008e 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-venus.yaml
@@ -46,6 +46,10 @@ properties:
   iommus:
     maxItems: 20
 
+  operating-points-v2: true
+  opp-table:
+    type: object
+
   video-decoder:
     type: object
 

-- 
2.47.3

