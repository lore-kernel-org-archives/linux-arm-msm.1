Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514551;
	b=hQZLjuGkpfrebKRnbvUure3Lis9whli1wB4QN4Ms79vOhRLtwRs2n9SOVXqB7lzPw0Vu
	 uXEgS3fMYC8Z1/EMbd0SDJaYTcjT5jtDC5cLVM5V8cMBPSVt8gR6K54uuPDMOmK03822S
	 m76q8WPLAnt8x7qkGfFd2ooQKNw4jLomZ5IMb0tlqKB3ttxifz5mqniyVGEo8yU+fvEJi
	 6aLKpnFwqvqo4vWF26J+WxoA53vejhSrHnT/Pdjv4uhxaUKnIZcJNh9G9W3JIFW1DCORX
	 nO4AMeIv3s1urwuD2C3MYgzKAN0fy5hTvCVHfsIJF/HFoD9qnzfgPlUgpSrwx8wiD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
	b=xKQQFEVGmHKXDK3mBKtvsE9bHdgNpCwv/sk1eMPMy3Rbbksub6C2fVrbaM980qciLV+P
	 /zFD1sejehFaSExhNnvrId4urTSh9p+QWn0ZpJyorFDn9yvF+z99vrnK4Gz/Vk9J2Jiqd
	 G5dUD3RpvJlRjoaWP5JDNU4LFv9Spsq/X2wNDfbmo5dZr6SwpEMWEmisAIbmFq8psfybu
	 TXIlGYvakUemlrydH/ALTAfAtT8GV9B68zTT2ikRzmCxjFfcYvrqh+87E2X5RO1WgvCcV
	 u4voVxLEOuoXpLBi/Es+BqAr7zJmWhZ5xg3ihpTPcosNUSws4lCgN2HirfTbbMTrIcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0ECD606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0ECD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFGNzFFl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hq80Z4zI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQe8c3463576
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=; b=mFGNzFFlkLz5Fupv
	JGYyXhNzRANyXAQFs6diYNggtwyl+A8cHjmJ+FGQk/Prxw8ka/mJZdKmPkDSaoaI
	yPhLrhoqy7XwU909H6ebTv3djK6fBLpf7gREMP1N7uEvUVbQZ+vdD9KDqzj10f+I
	Ag2M93OLLpKM2Yj+idQ+9igm4XXGTN/dg2GCTtHTIiCSOhPgry2VsSma4+JHmIZ/
	NamGfV+LSLndnWSmU4rh9aFv9zdyRNHDbEfh6lv0UgdC4Vr74gymuAEfnZQ76sCb
	jrf46x8zbg32c60xbcrEyLVpFsephOQtqJ9N+rX7BvdQ7vvuXrvxXDdV/cVzCMnI
	A5AEDg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgj9vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso202237685a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514549; x=1798119349; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=Hq80Z4zI6NCeeSjaojwDCVsU4Luo+k0cosNKvboz850ZzgozQbhFIQw/uh8RA5E+m3
         ppiZ7h8UIN6/n+vq2Ldx+FbsuygkXTY5mTo9UAtej4Xex6N9Y2RWbXkM4ilyYrtSyQdQ
         SA9rP4mO3c25dWEXhysYnHjwGetkm6KfMM2ZuytweWMjIT83TQQn8Z6ovsij2+XXT3rh
         GB5j2iDM9hhXyD2+6LHWeSB0ZH+8VIfLloBPM47VT6fqa2ARS6Ew8SRXdMXvHTp2GF4E
         e4U7zmzdpg8mfOpHQAIS7bCiWTkTMlKkq5HWzqSS3bzT5VFcooVjfytcB5sacb+AhuPL
         p08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514549; x=1798119349;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOFb2w7X41pmtcXClA8Ym0uhh0BlVCd4e3mZ6tds4FM=;
        b=hARKNG6sE20XOg2I/m3yB+ipwlAo5FiCBbJM90xD+exrC8OEbC7HmyODi7cUJEfCfm
         sG5Fa2dl52CNNUpbnUtcRBncvviZuOtopUVguSjOTIriPXwm91ehVWetiMFFl2Oxop2p
         KLZNKr5gvqlFzDyFKIkEt+J1W6eFr0VLNQESv7snVWn/EiT7PtLzUAoSjF1IlltE2CJ6
         xnz7f51WFFXDdBblfSigb8stE1R3I3nHYv19GtSf/lTnEejDsMIxO7XzcG0i/All+zFy
         N4YNbUHR1N0gg+vgcYvP13IeU5Mqfq8QxrKI0cH2HQG6+dB2HcdrwZmUQzgGuls/ol67
         ssNw==
X-Gm-Message-State: AB4q+uG1TWisEUbQ898lq3Ex6J6Kvumj5lPMNMYNJavwmVFSdJ2xUoh/
	pO54dSQnLiNzG37XzqCpclFoyF05qw2jSQzIAF+2JF0vUofkLTUFjXd7e6F8AH8yuKuKoOToryo
	OrtqAMFOAatvx2rCsRdfbJayBcE/d33Ify2Rfxwqq82nabjpIMeYzf0XOU47w2ckgwhs+
X-Gm-Gg: AZFdTZcDT2/vW3ket0gggMzbt7pF00Xc/9wYPNygKnQuF3Sm/cg8wVFm5s88zQWmnQb
	gJ2TwRFuhHsoKvozHX541wIHvz/Nm/ZKgP+22jhwtmbFoBv9Non1u9AsJsit3ek65FPjGXkOjfX
	M9MHUM1ub8Tc+NpJYS+iOs5PtyzD+HDszQbbGr6IU4huKdUdwqjOe69lwLH9HmnWPGjV1MqDG1B
	7TgF6s4uyeQzC7pRjVzyNaROMByXYposycaB8vJ5xXUyFjpn31Tg1tMmEtfcMpeohA5FhW1ud6c
	H+/W0bYDloVFbk58bBKWOKb++CPDRWA5EdN9GQACOTkZMYL0g11VZtov7+YCH9L1Y1skqiLkrAX
	Hw2sqDUf87fd668boSKxSxaATcYbXjJR0MK2McGmAzkBS9QTRAhWK1eZ4Ya5xc6WwqE1faGX1lS
	jF/t6kimNnPwxwJOrH6jYWqoE1icOOgJAlCUkW2eFaL4zWRrtNIfSC/ooapfbuX6PI9VFDrd+E
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570614385a.33.1797514548786;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
X-Received: by 2002:a05:620a:2909:b0:94a:7620:2b7d with SMTP id af79cd13be357-94e6df10ab0mr570608685a.33.1797514548195;
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:22 +0200
Subject: [PATCH 1/7] media: dt-bindings: qcom,msm8996-venus: allow an OPP
 table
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
Message-Id: <20261217-fix-8996-venus-v1-1-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=945;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8UR+paELsTmXaxuaMVD2Bd+SerFn8h5+QixTWFchmAk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UtrfSKhMEUsyv4BufdCRP1pqtR0JnVHl3mY
 JiDdFkcgt+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLQAKCRCLPIo+Aiko
 1SZyCACp52BAF961Ey/RSkTlvq+MrZAL6V77ojwb3MpvQN8/vnicp+DTwdQTScxnjvG1nY7rDKK
 8WEDOx4kIYSN0W6Lww1LjQyJxLZ16sdCxRZsVduinJ40fhUqFKqjzlOFq136bv49w50wmn/ZBXM
 Giep4UQUIAKY7ijIsZxRIE5pvk3a0+ZSUpR8FL8wcyAOzi5xK4YRy9qVrT/d2oDK6gVpeOyqXwx
 rnFNy/duOVycrVLrVxGbL/Ymao6wbxObknW8jtI8O3VB2o4iGdyo6+kT1YuJR5zQpabRuMsUnfZ
 Hq+Fvz0mLHuoBk//eVjHboeLw/xvWB837oDxfoETJ6Vh7/cC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: ElzUaiSakxXpsUhSGplgRsvN65a0t0OV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX6RG30EuGXBjM
 ISo/zECiOh98co7Gfy5I7zQ6UT0pmmPMP7J1Ty69ZKsvfooGFHrxh2Fv5SY0AH3vdG/a6TUsVi8
 n59BvOOfps6v6A1VMzN8bTtX9L8bGosg7id6G0lajyGXnZ4PeBsMNwUjjKQNcpP3rtaOm7Fyrxr
 GV/3OS8mCiOFMoOHfbq35jFKzvxX2eVDJTSjvUumdTBklDzE7ZAa3CLrF5YnvzouS3Ce0oHf1PO
 w5IbYgVHnLca0dAYWWKn7sk6SCgInhyoDqp00ETliR4pzFw6rJohC7sBgwuFMB3aWP7YibrvTpH
 oSPi++o/FvIxqxBQoUj0d0bkBCFN194gX1YaqXmjmFrHcSt8iYKEhpc1VYuk9wLGnHLIp+mg/U/
 ACSxjuFc4g8xBwW8Goth4QYiJD34iLBRGGRYhAamaXjk96uhL2S5U77eMdokGE0yM6sdpfVIEyT
 8/gp8hfAvoDz4wQETFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX8Au0+/7VeyiP
 zVcggFjTpi5iPBHosxAJFC3IaOP+j+gGtAhgS9lkox38EZqjXuZRxrQNC8vY3T3MvhzUxBnNQoL
 roFriVRS8FFzrD6zCTnyWQ1MuvQOGYA=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23e535 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=YF1FUBKCHCoxf4kldB4A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: ElzUaiSakxXpsUhSGplgRsvN65a0t0OV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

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

