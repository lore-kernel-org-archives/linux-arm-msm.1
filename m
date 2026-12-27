Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361214;
	b=kQN3RWSwRRRPg6QEQtiSTNvTw+/j2NrO0CIwSY+PcBJA4Hz8mUoSvMDV4TvCbAgxkNtC
	 YdGLHVKnQGoY6z1BhjQZshdzEMqWGmz+BOMlqZiN1FU3SEOd7T2C4cMgX4yYPrM/b4MMF
	 w2KP9RYuItxU5ot+0mDDWl7TAH6sByr3mQzWkwW+uQIdjL1ih0dz5IjzA1Weh1HpTffh7
	 aPEfCmGxkXfxwO/ul1CmSCSLZTcsktjWZ6g593vQDCr7UFFwpSgoFsqQbO0VqxcS9rNW2
	 o3SNdqjhvLf1JOSNbzQcBIF0WZfyZw3DGxsu9ZG0k5X5OaDnEtNZYUa/lMaFhXQZ4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
	b=VfPDOvFBjbej0eSbt6nEA3r8sBH/biGKvp9Z5u1oUvCQU7UuH8A6e2YQtwFHzdnhHRgs
	 qEi5KmFWDruws5n4eDPxwtWwHAfjL1nFVhWcQjq8j5g3ct5J2yne7Kg2fyqigQW2/CHr7
	 dYDCnm6H76ooB8H9Q67VF+SBsbNLnrLuhf6XkvF489XiyW9/4a2DTTukLVgLrR5lFowjJ
	 p2bLQidcUNA0OTaHkeI4gZr+Pvd1bPLAla/2ZtfuKnkei4VnqFpZgA0SyGEFIArXJ+J3W
	 IY3zkSnYSY8qtuegq3f2P6ZIXDrvrg10sVX/omodKexZqmLu1pW44eFkZw7M7fWNO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECF8606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECF8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=enmRjpOn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CoYH3Wht
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7uvaf217727
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=; b=enmRjpOnplOrCu2P
	bs7PeR842qocWo3fGyKWn+GF0qmC40SwPfS8Uw9nuAbhxF9cB1inaEsk7ADjo5nc
	gleXcE/o7UE7P0r8JNt/QZNDJFVm8SY1stElcIOmIPqxKGGN6MfUmB8Ql0CZDu+g
	e55hYbCaEsurVCyK1K1+fipwFuVS2eFHdSFRHKspXoA2Kiy94KGwAL3kvf5NnFCV
	7tfHhsJvQsrbNTlKX+wF8WFfz2xaytN4fwI/UsjIb+/KFD/3pB6ZO0uH5092opwG
	UrkG2Dd3QzByPjNHRzPNnWLyHyHDqp0EsZzJx6yUnXMd/HovyOLWGTHLim/sUN07
	7LUMtg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrj9rt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:46:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso686425985a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361211; x=1798966011; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=CoYH3WhtQDeRbEhOXX82V6vNgTOcxyYtjMhCNpgsTelYcZC6G2YutiIRc3JRnmVJ0p
         BdqwnyXuHPg7XrS2VyrqryesF6RG8gL76vvvOvG1gFtO6GzUnpEzaaI3GG3H0rcRiKYU
         m418qP6aOlijsq5vhnl6LpbfMWjoRujie0W/mq38qa+w23Ysz9PvSJ7NJJpN8vZGG+yb
         IJjknbUpGfZWjvLx5o6knEPQ72Lo4AOlGL530gA0x/SRkYcqvEjWVyVLZ75Hw9hnI7zx
         NH90k5lrzo2FXrmOehnxm+7Pwwt1AdlTo+v4zGBWeFKfb9oIHhqAwqKbvgDwKTG+5gHR
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361211; x=1798966011;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtyTNkhmuwQmRlEDTdz6x9eXwmh+Lf4i+KCHbYiThts=;
        b=w6YMJW0q8JxveD3B0ysPDGtDzhcnFRmXVrAIQsAm2SnL/JroQ57ACAlx2DfezOjts2
         hZmJCH8gtn7bP6yAusHL+ZAmFpzDgvl55LyOUv4yLnBk6nUiJ7UCjKlW9re+9nsTICLU
         9gZSwL2ty/7Llr1Q9YhgI8DV5+vEcfv26I/syhmYQTlIgAaI5SrRr1u9eKxtvmIw8Ebw
         Gk9vxsnF6MbBPuiBZUJuKG3aKnf9wqjiyXaaab5Wbp/OOA6coUoCnhAmxbjDOIIFeAHF
         GnhxFJpIJz1Uls8Oc8kvG/WSRQux5QkA2aW7WBnKY7ejLQq07JNy+t4uKeuZHguyea7A
         g1Ug==
X-Gm-Message-State: AB4q+uFRvydpVvFlDgcrbdjF0kk0/e7V77lAiYy12cdMdpLE9dnDjtmz
	cQCIjiky4H8zEN36Z3fA2GLgt0skkgs43nPS5LvYTOdvs0QbPe97gE5zkv6Ba73Iya6GW0q0Oeb
	oiVX7DKVooiFzSR7qNKKXL1FQ9ujv70qZbbGAhY5omVkXhDVXMJbQ/6AlcHfOeZGdddGG
X-Gm-Gg: AZFdTZfZ5fsltkx9BqwGbFVY1zxUaHMa06spSfthIBw4L5NewtL+A6IH9ZQgGcdaZcs
	NqeM+gdHYuGRTuWFYMdPT/gDgci8X4vKl9dxlausM+dJ2vmTBSQYuGNeBNvBmSPABBT66HDFrWK
	99MQbJO6LvErKFn5Ygjivmrpacl6eaAl24KmssBn0JepucxL3hSph1ngdBaZ7imDIH7CkSbvXwC
	Zi8XOglUAcFm7lZAJW7GhArKWmSRK+tWq/Cf4/+WXdezNK/Z4WVWdcMXXVvV7ugr7jqjEl+gYbL
	iedYWo9KCirNJnYXyZVSKErCoKBna5fqrlP5C0XNu+nD/S1f417ornrXQ1NBIkuHiv+SXVCTMTg
	4ZDpbhuS3Y/Z03ZVu+GaZuDi6v8LWdxnQiUkiFD3/sxMj0j0FbIze5SxeuX/SzzfMBWUj3jhEX0
	5pWsStXlF51PSzgXGozemGiY+dg7svXB97UB27O5H1djQfiHhLsU6K6EGA5A2IHUA9dtF/s8DV
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011563885a.10.1798361211384;
        Sun, 27 Dec 2026 00:46:51 -0800 (PST)
X-Received: by 2002:a05:620a:298b:b0:949:8119:6702 with SMTP id af79cd13be357-95627d16189mr3011559585a.10.1798361210646;
        Sun, 27 Dec 2026 00:46:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:42:31 +0200
Subject: [PATCH 1/5] clk: qcom: branch: Increase the halt check timeout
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
Message-Id: <20261227-sdm845-imu-clk-v1-1-13d6b5290782@oss.qualcomm.com>
References: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wy80D1jvUd0fBNBE13lO2p5+Sihs1I3BVB9ldWILTUs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBr+Pqwx8tCSWDpwVduMpp/6tfASTPgB5fJE
 n8qSb+InoCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQawAKCRCLPIo+Aiko
 1SdAB/0ebKEDhfgbnOy4a7RjF6VP+2+JTEGa609cHk3/3qtebKUGW4QMK9gRCUgZNLaZjWGTAgo
 iqQ/YmvorgzzDW+pRoK7qACEAejwoJhQ5i7O7nfgwcOV5VnC7ZLIivkgWWm+C0fM4BwcVcRRHgg
 zwydQlL9jHBddFIEqxKWtE7Instwoe9PUJuc+FNgd4j1JD3OoKEcbFVxG4V7GXWPfPbk/7XgjcT
 FF6wZYgu0i4DGV63K1zUFcFN78T8XRltPeV/o22zJs/N/4bNQUb9dtcFLBPrV18ecPYKEE3c8t2
 tXOx48iYcvXXtFVvrKhngCz86mIYITlcySBN0aDjpITSZy+p
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30d07c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=heN_JOt2asBP3dJDPmQA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: QphH_fc7NJVtuyDpjeXTXZTy9QWLC6C3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX52yI3lYaa2gV
 mLD2DEZoChVilfv45kvKD75kJ5kbm1hwlU/yRaeHz+RuWtWOYFfDpiBJnU+l5dr3wqv3Pciqte2
 MVyJBClNx4UaW8bt8lOV9PI2Cnoy3UI=
X-Proofpoint-ORIG-GUID: QphH_fc7NJVtuyDpjeXTXZTy9QWLC6C3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXyKnqr51Mih8e
 20QWDZLqLUVONCBW++DJIjSJS/pwANFwKEgF6e388iYKDhEvn/Ks2B2e7vqB8I54iMUXyLakRIC
 FN12g3YVnXI17U6iPkXktnnN7dMHDgIHm4gwTFkFHSI8bgxIJu5AzZ3pvpUe7Mz/bPrXQEk+nLe
 39cBT8VilE8mR9SC4nEGCqRHMfLZN4Wpzhpv10IRkCMdaJ8A6WTmfFMC4O/kd7Zwn8oRM2hpbCI
 IR9ku5i4rRzjS1Zk2bv0Czcf+yKIY2Yj99IEvWPNKpkN9vOIda1SIlH1fbR5hc3GqfT4zuJtkn7
 Vq9brs3FMRbZdUc1rL1GVrodY8T2fOcoyWKcVwSKmrNGAAlvqJiM2vsKC/vU2kwJoZx94FJN1tL
 PJSZqs8V3Pe6zO3zsVLIwnRSxg068YmZqJLSccjLKeNtzGm1U/0rerSPiwJYd8eIHPV7YawgJE7
 +VNf0HfocsM0aoCaw1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

Enabling a branch fed from a slow clock can time out. GCC_GP1_CLK
running from the 32 kHz sleep clock on SDM845 takes up to ~210 us to
report being on, while clk_branch_wait() gives up after 200 us.

Increase the timeout to 500 us. The downstream msm-3.4 kernel made the
same change in commit 20ca9d193bec ("msm: clock-local2: Increase branch
and rcg timeouts"), noting that the switching time depends on the clock
frequencies.

Fixes: 6e0ad1b6c1c9 ("clk: qcom: Add support for branches/gate clocks")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-branch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-branch.c b/drivers/clk/qcom/clk-branch.c
index 444e7d8648d4..acca7a3be835 100644
--- a/drivers/clk/qcom/clk-branch.c
+++ b/drivers/clk/qcom/clk-branch.c
@@ -77,7 +77,7 @@ static int clk_branch_wait(const struct clk_branch *br, bool enabling,
 	} else if (br->halt_check == BRANCH_HALT_ENABLE ||
 		   br->halt_check == BRANCH_HALT ||
 		   (enabling && voted)) {
-		int count = 200;
+		int count = 500;
 
 		while (count-- > 0) {
 			if (check_halt(br, enabling))

-- 
2.47.3

