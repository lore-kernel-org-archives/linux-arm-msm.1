Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591122;
	b=nu9xHG02m0ToGTlWHRga98sQicqh0VK6fhkLbhbL55e8WrrB2P681soh9b6P8man6g1m
	 eLBRg5p/IPojO+lFcp6XEPL2Rf+PGRFO00+4eRwkfX4pJY2a44tOd6FNLid9PpoQ2dR4w
	 cmdmF0PZ7cc1/KqqbpOlTYBjg6zyDXB00KsAVM17dXBdD8ldEAfbT5dF80Il2j5CC3pHH
	 HuPIq8EMMRS8nh55QiOUTMjdJlHXVrWLTxc2HnnBUMNZixVcB49wLM1L85DPlcqmfijzs
	 mcMNJhHFZ1wW7kk94+2PJsEvrMZYdoLfCIbBDw+zuwEyWfGlpG+WBVBYokjZzJJEFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
	b=G94qIZ8RtrY+q/dQ2uqs2ZACTEQAIyPEJiVpm4LG0d9YLN+ZK291HFPNa/g/dz8oT/WB
	 hvdy08DdZQOySntPzNQh+m1DRSNxQuGyuepeMUOg6kmlNmiKvuRbWxlJdunwREKurgQUE
	 spW/q+yGZdd97D/++j1utT4ZSxQlfk4SqqHY6vq0/4wFncS8hIK8b5c5r13I16V3RQKnB
	 PZRXhfvd8SRodbI1l0QyjVQXMGGhhYPejphKdQHbe1lvc5WNm1SwZXETHdv7TMneFiH1z
	 uOu7K00dD7DPexJEp/B3xKMOJcGE2F+fRjAQsp9sTYtKuQN+KJAAHdEPy1SIdBdvASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ot/r7h1F";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1q+bQ5M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229CC606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229CC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ot/r7h1F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1q+bQ5M
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qgga3768018
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=; b=ot/r7h1FE36JNV6o
	cX5bQdtH9slrZrWgEFSn38VDgn7G1h2LGv9L7A6BPYyI/0zPtsrb5ALqo/b7lNMh
	xevRea9BCFHkjXQQKV76ZZBCeMZcw7BsP4mSYPLXW1CF+nxeAKR6DCqnw5ZkRW8i
	RWJUwqpe7qCOlTkcsBfagrznz74mP8FuJyTMusSSLOcM0hcCWibUO3hTc5h9K7Tv
	uj1ZwQxpihgnND+pjMI3EKvKaSUi5B9l1aiDT1ixOgShMSD0kkFcH4jTsnSvBiTX
	p1XvO2I6cmB0kmGS+kB+j/k1EfEiESdhBAIAu+0eXnfiVYZRFFIybQgSbH3eRJhe
	ZrTHMA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vcac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:52:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso1330226b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591120; x=1798195920; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
        b=W1q+bQ5MHQnjk1Gd6o4oeg3W9T8TxldxoQ7hmojPgfH9fCORbunM8rCVOaRSj8BCWY
         I33LzzXNixvA3M3VLUs97vagBCnLgbKdqL9/uUAdTIgauQagkEU/MPc4AakL9kBJkRAN
         bxuIvHU7dbtHOFuih8lQyz+kOm1l+m4QOjMB0w0v06IwQ6c2mFYY66G2p4q8pyTq0TAr
         oI3fpxPJwxCykxFWy6T7+x6HtNPRg39dHhagM0KazKQTZpFExTiFEOtpPWHPhEk4eqXB
         xqYJpwspNtY7Oe8vqR3yPGdjKt5lex+OIb9pZeB7i8Zi+m6hfCrZGqCSYEpgtmAnqy4B
         BrNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591120; x=1798195920;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1U0qq1YTb4u1PzivUCVhAKkRsbf+PWQW4L94sPmCQo=;
        b=Ddkq8sWa2p3OKaRuGFViyWmIS9ST03n1WLElrsQDAXURRLR+aN+mDB3UNciuG0HHAy
         Uf3ROx2UvJTanQfVgAcB0WSuAjHqFECU1oMnhStRGE0NFX3Ri0l/OqEikygmgaTQwIYI
         0LKEMJJY9YRa3uLETREKqNxqtzmazW24wtS8AMfJgOgrf/uABSNmjEGvlkm692S7a8qH
         0F0SiTlPky8Jtim1AZIJVd90zoWVmDSSS8ttD3qPS2SmxibO47jjNcsHkodkXkpq2CCt
         UaGGz2k88LTupiNZPaoLYte2Ns3iHHxNhC91OsLDpNKXromSgpWhgGvbQrbIppPv27y/
         kFXg==
X-Forwarded-Encrypted: i=1; AL+hErH/EtTzNSeO6AiO3JqpaEMV5Lw5IhRFgn9UeLQkFZLeHJnfqbXoOVAH2ryh1QgkEDqP1D+T8RIdnlFyOOQ8@vger.kernel.org
X-Gm-Message-State: AB4q+uF8iiuNlmLkTXfACcTv11Y7aWPWdaiDEU57Eygu7F0G9kKS/fTj
	oW7idb6s5pLkHfCf9BEb8YJvo7HOXNM9qAwIoRVAoqdDVAO73hOjDXn6HvK9OVTTOGxdWgGZyRG
	qH/ZfETqjMI/citWzaVT6C5iZ3RvPOTVIK/z3t7u8/RePuTkt/uOJDaET2kgtgArVE24L6V2smN
	17
X-Gm-Gg: AZFdTZcosLwZ62gsaCCKFMOnXHLEevwuO+fVoVdD5Y6E5M69MP3ZcxvQZ7wg9kAX3xK
	wZy2bX6t/Pg46QbpBieNgXd+sO5/3IZ3GQ5IRWEXRBnK6B45CbHEmrjIq/ibLIAc9W47INj3erO
	8VsBNxqIVhxMsJ7loZLPH9LJQ3DNFAgOavlAOtSaO64x/jXo3aFIsdDPuQuP1OMnBx9GLJh4ERG
	E14SkYqTyHjuxuhYa9y/LdMLXalb07wGrLlw64DZySccW1poYv5qmAAnJ/G+9Z4BVMU8k1xrYEt
	6S8JAUUsLC56tkAH3ZSMD6sQyy05e/sdbbGWJ5UIALD2ia/Gu7J70KUgCsFD0SGOqL8kgIMWE1C
	KFHdeKxw6UdT+du1psDSf++558SSqc+w2lGN+8fllmrOEoU3PML9nSawLVOQlXJAvIlU3ELc/Ey
	iNB++E6gdSWgXcWq4=
X-Received: by 2002:a05:6a00:1413:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8f2123b6e41mr4232945b3a.53.1797591120300;
        Fri, 18 Dec 2026 02:52:00 -0800 (PST)
X-Received: by 2002:a05:6a00:1413:b0:8e0:4cad:4928 with SMTP id d2e1a72fcca58-8f2123b6e41mr4232924b3a.53.1797591119849;
        Fri, 18 Dec 2026 02:51:59 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:59 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:17 +0530
Subject: [PATCH 5/8] arm64: dts: qcom: kaanapali: Add MMNoC interconnects
 to camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-5-b4865dc93199@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 6Z6XdRa4fx7qgRsRtkaiAXk8kXuI-ik2
X-Proofpoint-GUID: 6Z6XdRa4fx7qgRsRtkaiAXk8kXuI-ik2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX91EgfzW6c3f5
 MLaYmQ8Yy4k8Z9LgxzsqYjXsukcpaDWFF4hGDjM4sQeDhJ4pxM2LmfFSPZtq/QknYqOjNEZeXR0
 eWw4SQSZ7ywfpkiPk+Gj7QqpoXxfznrmMLI3xkY7Zoi4ZGPRNszYp4mzI6FoZIKc7qHTmGZ3+7d
 LyPG1VP9ESBrHjjGYxwOnZQ7ZE12LzKTnND86EAONRA7zWPa2hk7nfMXTbjcXRtTd5awj8m9v7E
 gXyGpwRNAaK6wLO4MMJwdonrCPNcFO2JaAq5KhHEcGs+EjMfTmpovoP7mvy188D4mztq4tSPLhO
 AposoBqwrDnVe6i3yaP0dIp448NRMdb3Bu/RstQHuFlYm3IvpmNCQYAThgcMHcIscaTjq7GqLIs
 bsoIAUWYkCVyHQ8q4lray349OkM7UNzSKULfWMJ/io6YNfksQ5+LKGZJrsPF7Ldg53NGF1F4njZ
 zOKqo//I5qGYgwfHRnQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX0xVQSmOm57Xb
 S0bnSYuO60tiE9FOfyyIvVQa2ls8DHBvZrQ+eWOeODpprSvjfIVBNVDybkzX4bLoLi2je82u8xQ
 mQgHJDAKZSzsefIbp9hEC6sgx/7Ni7Q=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251051 cx=c_pps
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
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a1b02503e3c56bbae85c764629535..6c8725e1fb6202cd29293959771f208d00086ed8 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4121,6 +4121,9 @@ camcc: clock-controller@956d000 {
 			required-opps = <&rpmhpd_opp_low_svs>,
 					<&rpmhpd_opp_low_svs>;
 
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

