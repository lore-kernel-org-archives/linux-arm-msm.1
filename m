Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479824;
	b=KqFx5auDKzwPqSeX9TS6D9jWxPmPEKYUW/8/N/zIEIFHxaHXv//CQST1K2IfM2sCYwls
	 Ymm60lBdRFxQcCqjkt/BG2QwDas+EPb2iCWw0t9O5mA5h3rFeOq+ThzO2eIVIacNf4gj2
	 g6KpgtO84YjZBqONS33wphI9YtXrTMRtag63jnlk4PLrbVQuePVbG1RLGIXiOh2ioIK9v
	 TnKTP7hcGnk5jzj88sjJM+YITHgoN5QvR39O8oLoM9FANBUD6jiRgeAa1olbXcljqTwZ2
	 TpMcKmN/MA2PtKYoqvRhmNL8iZHgdAPsiX358aMwNeWQJmKoMlEK8fK1WLUaSrTy6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
	b=fmxifHqPHczryr8kPro83K9Uj5GbWPRUVtVAhh+Q1RAaw2k2oHG2VsmI0dwO+4ZxBEAQ
	 dbGE5RUFeoVVEDyBJRIdIcn8Hl/0P+PWXt5UjhYxh4KsfqgC3+xbKqvXmwpW2zwTfWLWK
	 euu8QAm93Hb6vOMifo0zmYMY3Co9SYR+DXYrF/9Y5QntXTUWs+gAAyZ40sNREgM+RxS9Y
	 iuHDIlOONLNtr1hNy+1ecJ4xmGrPgfbIcT+YxgNdIPn99Nofc+dmeeE82Ld2kbyFNvYMK
	 8Gjv+Si8Foc0Kak+bYkhNpQFbSTIDE2za2nWagQfdR4KSJZWfimNn2YdkdrH23N2Giw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58080606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58080606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBm5T78x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHEylAUw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bQYh1850202
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=; b=HBm5T78xvlH4bzVr
	ghgEe9oeZI36SxlIOuPfV2ymSMz2uf2jPEgSLABHvl3sDzDQA0AsWvv3YyiT5iOK
	dyIJFcYVF23TZ10RM06OfHLY0ysg4GZmH+g1MkMrgJwyY0j5bnxVPrRBRtf2Vl2g
	J2id4aXWjAKJGBVUD8655akdcd/5LrRcmD6zXfVN6lRhPPuZX5lQTRkHDoFxT2Lk
	DTz4AJW204dw/Dgmt0ambocBijqt5Uw6cygj7rPEA66tVlHY48E0QD7OgKc/pYMy
	2qsNpPFhYnbj52cO72BuHjUXYCpoCi5bMMccAoU+Wp4ZHnQ65QAUsybAFT0L82N1
	dWRRnQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjbjg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:02 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so267383b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479822; x=1798084622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=cHEylAUwhuQfVzF5ig/b9+RM8Tf1sjKcdC1G4rwslRVKZBqtu8EOpeVdbQwVwkBSOZ
         gyUpTFfoiCGhbpdtk7koaDxkDLXkatkAVbQevuo09r1vnY0SVWMbb+GAMAYjIsH6Kxj3
         vVD2a1fxNV32BlLhyXCI/IGuYifzz/3Zu43fAb37WgaUVsMb0ZqUCSHo53vidvbi5jZe
         1+Dtyjo3dx2M1hLHgsnJstcwBzQ2dGpSIk82q4SdFnql2zx439Fy6UbTDdwwVWx0AnoG
         iCZh0K57lEQ2nKrpdpi6qE6HjlWF7jEf8v+GhhueElyg38W3IwZ22BZlTXSKoRcHRa2L
         /ABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479822; x=1798084622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBTjVxnGBWzsUzTcAu3fwR7Z5FEhBxoKJY7MI0M/uBU=;
        b=kz5H0tk6yaKpFtQN0PU3WRCVEvY3dtwEM3nZ7aC1m+efjwM3hGZbl9dXJhQ8mrc11C
         kgCc/boZiUDMs55NkZTm44Otw/jYWwKM7lpHKk1SBvMJhBhX2YEYZxZnNmj751tougkk
         IjReKPBOMHv6FyzCUCPXsAyLprgwCXndiEpdRAjjItOKwITPMz2JR2/9zZdCcZyDbG5x
         kk9OqHl0tN/Be7JRiJFdAc5v4XM+PGlXgkuX4d/6AOg4cnJhnb0fBlV2HmxVMsX0eFs5
         HqoLc9GIyG5hBztHxm0iPGvngEb2+UukuQGHgDwIXWRvvRUdoDt7X8MBN3DyK6+3URR0
         gIXw==
X-Forwarded-Encrypted: i=1; AL+hErFVECj67I5o7DyTYRnLHY7mNmIveM9F2w4unr8c6R8eOLd0+fjanuAwJU3JnoMjfKf0/e74KiFif27nYTH6@vger.kernel.org
X-Gm-Message-State: AB4q+uH5iXzs40yXu3g3fiuXM+ZOVScl7qGuZPWXxwOdr16Xpr7FnKex
	eeGZ03fC7Ec/zjfWL7XHOWpxfsFZ7y9vUAL+DwpD47/eiEnefWhOskLkLLxAz20mqv5TWwF5222
	PgVUbZmZnAips2AyKYugjNQ3z5UqUn1C+LyZR+bUag8Fw0nvC3fXT3mJuVuRGkafrnKCo
X-Gm-Gg: AZFdTZdmge2yD5pPEw1a3pcQ7d08Asllk0Ybr+ocqzBuqNjExcIbPtL0/fGR/TGSj+m
	YFmL/GdYTPwICMRgOVaWlAFoJszfmVDb6oiNj4QSqvC4BPQdmA6wAFJbJEDErkef9N7K+V49brl
	oAmph3EvK4msKrXJdA4xtiiZ1G0IH0r8yAFDE78+CbPokutV70vVwr+W2rw/u7/dfCvolccpJDi
	Gt0NZJisRx8g3AkqRnzz+LQis0HwJHp9MgG3OoEwzPE7Vnic4BU1IIPz7urCwB7pGTWyqvlef2V
	7TwXTQZJDnDHkk6P7zdXh3yy47qI8NoT9irXvaFcq+zThtzpoTRKwRLFfl9ttmMgCKUmk+WsQmR
	CGS4+n8fjouNjPbiGuc/dNJjh4u6l0PkDwBYlqxvFM4grKFyn2GdksZfnhPCSQJ6jM/aCbGGy+O
	ZTbGkihac1
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248588b3a.15.1797479822144;
        Wed, 16 Dec 2026 19:57:02 -0800 (PST)
X-Received: by 2002:a05:6a00:1996:b0:8dc:85d4:566 with SMTP id d2e1a72fcca58-8f21141f768mr248569b3a.15.1797479821666;
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:01 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:09 +0530
Subject: [PATCH 07/12] dt-bindings: clock: qcom: Add Seca graphics GX power
 domain controller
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
Message-Id: <20261217-seca_clocks-v1-7-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: JmXIpwmqDiRc_ZX4uT03KugNbv8g8O0c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX4gbRx6TGQkaz
 HCK3MsoGLU7jd82lFr9sTSF1cEwP2a7LGPGe8ZXrUjTHzjZdSB5MrjCJ8q2qI7WB0Jq1BBCIt8a
 E+EYahJ3vSYSgkOvVFy6PWFfBMX0RIc=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b235d8e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=hT7VRaO1qRQS3xTvMFYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXx0fJ0WtNDC49
 kbtpgonhdwHiLmeZCbKfXQhB3y+oQQpyoS0rDuJvrH30c/m1tWmXtJzT4eQaLFQHy9nQsWSGKts
 o+7j8hMBZXzsWfDc6vv9DQiSusD3dG+F7yR2GtKo7MxpF7ZyCl7SyDb1BRpuNOz2IGdvmZAygcx
 +EcuYAF0vAvqvZ4bPTtDTLZFTtk+Yt1MHKTwWnd3reDoR2B0PrhZstodksuJdpOdNYPVD0CVNvx
 JrAXeR1cnjmdsaeiPYMcK28N1HX0PGpy9nfjes3Li8t6FQGOPlVb/Nd2cXcWqjOV56v1ajN6Glz
 6Z6kcT8K859ymRvc88hhN6Ol4Y7y/plpEOMpFOrywgoTorMRRm6fsPGfa/yuYRx0SZ0CCgvDG8W
 f/IU9TgKld144L3hBpp63aeG6oPDH8LXKkMtc9wC5yZO4ngrb37AACskFddq5mfAtx5AoaEHemw
 GIqhxU1JIZ7IjHAw7fQ==
X-Proofpoint-ORIG-GUID: JmXIpwmqDiRc_ZX4uT03KugNbv8g8O0c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

Add the compatible for the graphics GX power domain controller
(GXCLKCTL) found on the Qualcomm Seca SoC. Seca is register
compatible with the Kaanapali GX power domain controller, so document
it under the shared binding.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6df8d8c7ac28c26a89a27ad1b8ebb..29e018a9ec04a38d6944396f3c03dfeebf44ced1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - qcom,glymur-gxclkctl
           - qcom,kaanapali-gxclkctl
+          - qcom,seca-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
           - enum:

-- 
2.34.1

