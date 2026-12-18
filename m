Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591132;
	b=NjvFrjTfyH3e0ndQ3AZRrHQW7rRpXarvbJyY0AMD7NE75CXm17QWWIT3n/wYdCB03OEd
	 if9qET5kFlfNQ7aXY0JiYSViy0SqUC2b1zLVXyR2gHGMeQl+yr8PsLyCCny8Yd8HrgOEg
	 no4CtLykdKc2wT1eW7zTY9kelHJ2K9KydRibDHMyZZhncLqr6iRGUE9MZ4Z1cLFoMKlk1
	 QioqlFI97Ayg9FvCdiy5V80dWdlpow+FFKDx21VUFlNIpllonpLJK6QnBWMuqb4ahLt12
	 pol6yNIfFo39lWe/yqi9zyHHXjBnw13vD9kjeMbI9ythMsUhH83JTySepJ0CJzlb4UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
	b=GR6wahkMs4o0MIMrGLXNPSQP/3hCjl6iZkSHoqdFu7NOaCmeWr0YMVgvpx5HkgkCwwUM
	 7rIU7UoVvHgRi9TBA0HQmHDhwXg306bV8/O8AajSijOwnhXO8TQd0fcZ5PhNSiPTDlNNQ
	 vqOBAVejvsRDanYgtPMdVTW0tRtSZx6wkP4pJgicmx7w5sPb7o2prmNh2gOUd6bvxj6Ih
	 E1zY3w1W38Xtz2u/d2IrUAtjsC+DqVYHrmjXXhcKdEmmq21NPPrL/d0kSDtHHQutiazxF
	 vTHyLk3m4CxWAb7dgIlmGnREPWLMyygkJAyrtLhLk1Bb+a6tOnVL7ypNQ1lDOIjfvWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55E2606A688
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55E2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qet83767989
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=; b=okNF4HJ7gzTlEsxa
	7iZVAD7wV23JyX1PmfHro93Vv4kBf4IjNrhWM1C0jJwL5t/p5l5puRnbTO1Bfz5D
	1ljVZuWHKYEo0ew6hK9pPmw7psyxL1quNmTQtH35H1OF03RH5dOiYybTToMMxa/3
	AEQNEcx6u+dMvIbpSFfrwlDV6ZwJXjYysxNmK/qfZ6OSXeG3XNkleqe8IbjJ11y7
	eK+c4l9IO8GXUkThJxkbwcCQlopuYKkAFrvaovQu8x7pK9SyRaj4n6niXuv0IHT1
	2bZJaOCcyP9mMinPdiyai4ekuGCqx06yZpS/DMs2IORIcU6LhE6Q2zlj1e0NQ4wr
	HcigPQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vcb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:10 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso947004b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591130; x=1798195930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=iKXrdq9a2yBna4Exs/L4+CyTsbCerw6aCGYOG/T3RC9UjaQPcFMAwBXLVaeFjy4kR/
         90/hUmCFqrgq6AnjtXEtqooL/s5iCpDglyp2ARuWfl5t4wh1dfabs3nKsyInFYuTzw3N
         EGjQ90XhBsE36/o0Il/zzcJ7JHGJ/ZLPNcxcG0v/C+H4J8uBTzkKX+1/l1OrhOlT9xSh
         nC08EeQbRakejyUb8OmQ0JS5bmOA6Edi0IU+/uAQi1vR/5TTyLPPqPW03DiSJ0TMQsBB
         l9wVMXJNCpqr/Y4Fs6Ds1eZK7reUWbOLqmTaoNDZ2V7pRiRAhtmhyS1sqSDjnSS1IFdT
         zPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591130; x=1798195930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=dOGi8+Ud07NPNdkIHShX/KG1Gsgypx1eQcW0OqOSnusOncOWjc8r5F6Q2PENr5nmul
         NKQArQ9QUGDJkf1qmC4R4Pj+/4rrRr+79IsYRR+zG2uB/H3DFaQKozrFNus+CNNc/iWt
         /Uu7CsQJDOKIPvjee4Jjdpc3PqddFuEdDYmxJfd06zN+5k1auuoG8o4R7+JwnykCEZTp
         01xX9DxX1SytoMGFqJD4UfHov9SrLPGrYg5s8SXOzj0iwSZH9lsUy2gLd3MtQYbqwCFo
         7A6vzUYHQIaD0BBknqmF9lnRO3oNMl2+bAB4gjTOfBdEuuL/yUd6il0teUt0dOUlYe+V
         jW+w==
X-Forwarded-Encrypted: i=1; AL+hErHas9c68NOuGhmVTpvblGvaMi3XVazfd/CTF+YPK/nRyqDZ5tiq0nYmvyiAXQsU+9Ua2MCRjUAQiVEglPcb@vger.kernel.org
X-Gm-Message-State: AB4q+uG2l3UzVDC/goF2ZCf7p91j2YtMUOwiduliw5mkJjm6B0TPoHio
	9ZaUoYgqnoleJD9+cBPR0Rj+M518cO08Uiu8fAT6BkW5Qmvve3iksj/hJbRBQEi7npr+VzlHjz+
	3Fs9bDBb4RMRPeBIZJMHL8NWklpEoe52/cjuOe9eu609jmkirOk9LpTlMnGn+2BR3E4ue
X-Gm-Gg: AZFdTZeqBPKKKMq5Xlkggay0HqBE18DV3IlNGHxfqzvNNxS8ymJqtCX1l6EHokJAhmv
	XlyGQwgbBDR1Qr1jQGh05+k5cZrU5HzH61CLqfkzDpjMDuHWIG3AOZHZgXgJhQKQNSdLy4OPrsi
	2pO+tYPfiV55VF/Cwy9Q0mDmEaWR24KJNax3XRcsvaDokm801TDZdUKUXpCA4+dllJjOadgT0QR
	ptFBmTwnd40k4lybiwbCK0id+2JKQVTBo9ThcPLyB3GgaatT1OorSvo3fFTLUoyQ33aZ9TYeCWh
	jjlESlgnuCyXQnXDzbtCSH02zSEwYjV9cL+67+xEuKiwE62M0q3MOW+CdKWcwm3wAZ8X0yZhPUP
	EV3PdYtHMjwIUQT+Q3X8RbkqrMkxGv7Tbi5twq7g//bfBnpgHDncJUyYyQCS+4NoLEvaBt8uynx
	SDq9HTLDvFuNKcM2M=
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291960b3a.6.1797591130322;
        Fri, 18 Dec 2026 02:52:10 -0800 (PST)
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291938b3a.6.1797591129846;
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:19 +0530
Subject: [PATCH 7/8] arm64: dts: qcom: sm8650: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-7-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: uuXpEgW4P_lAZYAoIS6FhpqHgDPpt6tr
X-Proofpoint-GUID: uuXpEgW4P_lAZYAoIS6FhpqHgDPpt6tr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX8Iog1e5kM/Jh
 UzVqCUxI4PNoGkgD1JWuoSy9Jn5ALsYLIzUQHnCFQjnBXgOju12Ubn2uIhLp/QtLLkAolSXamTC
 M61+cm0bCklEU+Oobs2o2pSTJ+jfgetrEuHyIPIZBI4wXvjH8Ka7e61+uuO53jOpg6HTK1eNYwV
 TvZSFYRB534X7+RpFPrJMb+nsJrYFPU+DdCNW7EkLnHiTIfme3FytVYLoEakrgcYzRBo2w+pMLe
 gj6GqwKWvJcGvJeGDR2mXvNJBI6MlFwjH0wxcwbhx9oCfRc+XfUQWiJHvUk/gL4bQ6XqkufswQJ
 yp4ZbE4ZF8ZD/7dF5ykoUPMB6rnvfsic3013lU+AU75Xw9vTgy4IODPfXqaJ07a2nxJbgTrm99S
 JTm7g5WrQsJpdE9m6X3db1DEesGCfhp3KRg8TATrLzZrEHMO6fVow6EjdfdbwrGjARQeKXy196T
 CTXFkUfnpm+5bFMtTlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX/OiEhh+g3xSU
 PcSN585g7XVw0KZGK+gbDkQmbWJpBe5MLyv+NPtTwiheEdoP8OVBc8nTIB/Y3HbVWCgUaDZiDCz
 4u98W21y5orJB2l4fuLa85lNVZwlaB0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b25105b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda074d2d66d5100aba31f79b5f7b9c7..d20a04fc1fbae211de551249dcee020bd5b04b2e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5641,6 +5641,8 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>;
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

