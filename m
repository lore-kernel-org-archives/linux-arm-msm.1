Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145866;
	b=b76jHTwUtZ/uxSvAWTqk98YIDy3Yx49OAjLV2TUsL0BlhQCVao17ZPXEUV3qP396AHoD
	 MsNXpL65JmjWOh3y/kiZ7m5FDjDnxHp/2SFyJFrBqGoVP1MquJtJGxCOl0jUxgN93uBik
	 tYYIv5HE6H4eyrgCdjXKiInKy2jfi5aH/tjOP7gX1ol8nJW4rGJpy1hVtgGJyTn3BqZui
	 97226Ao3cpy8W3ZgzOP/1C+ZhHj6vkV7gStnokHLkOAaHkCFfW5d2vVFx4z8dZRnfTDUx
	 kNDgBc7a0pDxVaFB++/KNj7NhiEm2jd1YS+8nsxaGC87wmXySgAvahj0/5JTTxHeLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
	b=eR3fHmJWqV5NOCzyimxfPUXxLRT6uGH8r094lIdM4EZ8I43MaRUiExtxYOKuENOuB2Yh
	 YJfoLnMeEc2D60j4FjSiCq8rAjPR1dlqt8p/xjyyLDA+fBrZuBD8heSqXDGDkwDdrIgcI
	 9jzA/Hxjb2k5nQvoI+TPN0toZkIg5a2n6z4GhWb1Owzwm3ko/6zUUP74u2KiZSLTSi89L
	 bgmpF5FZsDM/4EOUAiV3QrUiNt10+TUQsiG8SaQhLUZGSRmxH+np83P1JqVNuVPN7OuCq
	 ZLHDOkNjJHvsdittxLvtlQta2M86I1R8VdcxScDleUnbweSgAqRqhgVmMAe0raDL2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPS3m7uj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28642606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28642606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq3pMhCF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPS3m7uj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7cSw284068
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:24:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=; b=fq3pMhCFirApSrOT
	0DZz6DCNfbv+ZpDu/60kKoZgFB6irKDFHShPKYkA1qsVhxHmhNZWmxmjwEw/TABP
	5pMW+BFDo1lxV2R7qALSpjrVjehe4ddHwIXDCjoeJK+Oafi6DAZVnN4jtB339upg
	DBpNGyBxJu0F4hGjYxNcSiUyXGuUuGt0WNthdN42nv8bT3r7Zp0KHYBcm/ArgV03
	stlFH7RYKyd26gLCy+8yrUwTWtue5uPYg3etFWnbBM/PtBevJbVWqV0ROPICjEKr
	3Imv9wv3TzRrSKbdtHCKOUGMIevhRwxPP5VtgWmiyHx1usiNM4s8oSHNvkvGOYCf
	QfcRrQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2cu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:24:25 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso17760163eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145865; x=1796750665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=QPS3m7ujV5BVH1g6FVsX3b/xLgfbyHvUMIJXqAESEy8UmRfjNpvoOK/IPErbT39Q6O
         L1fEGCsvaSis8XUIyJtu4dZaLkk+eSa7mjCQkVqH/aXXxg6WjuDISGzGC7e/jKR71OHz
         pLokyPxaoM4rBCRR04IKmHtHJra+KY0pxQyV366G1yfRvG7p00PLViCFA1zPFriJcPjj
         68l05vL2rakFd25MOJV1599TYJPVU7S8v9Bz7R9WUJVO+YP59q9eJg10wT+SQr18C/td
         zyB32ad92jZM4gmkvRsnjN1Vh0+v9inZLjEAMwUDz3y2rLnU/s1POCj9XtshIIEY2IzM
         sk1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145865; x=1796750665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vCMO34NbWEvI62N2k34WWADOr7v8G7zQAkgKG49rwg=;
        b=1IumwNW9yvW0z0OZMMQy8rR2jg2vl1obyBCznvI65ygvehqqgZnPqcqmQTHyiEI9r8
         mU/vZ4zRoX/u5Awo3zz2HspOX0rREPntUSFeISutbAHvrgD1D3rfA8tcZzBMBKK0iT2B
         9OrCw/dXiY6mCq/EOsXGqvIODGfOT+OzIpv5LYKFskctu1YESBmiark8ihkUaYL4KhW6
         Xaf30s+s/d7WxHLVKM0FR4CNFzYO7lSEWaKIxl37jDEomIvQ9Jl1al/PPXtl/YwYLdFu
         nVyn8JhJOfxk2aIt3FddGoT79a/60zlXz5vpnLKxurHSX4ziXUbFKS47gLV0cHITy4il
         LxZA==
X-Forwarded-Encrypted: i=1; AL+hErHsfnJaQ68V/MDkWJns1lkIfwcO7Gl1M08ai2REhfTrSLPAQNl/3rFxDKzpb58aZXcHHAG7Ka9SP4B/cCVR@vger.kernel.org
X-Gm-Message-State: APuU4Z9TQBNqbWqLHmCq5DaPEUNEMSk4yz5QMS7JWbEh7EFi8ssREbgJ
	cfqjw3uaYzEtDdBkcSILhZfSOyYc/XDBItCyZubDDn1giWAoa4xBjKQDQxsiTH0Axvv4lsitVWE
	lpbVIlBvWGn7bEiUxuh7BiKnoPW6Qkr/sYp37/+yUWOxXOhV0M6ckWX4vCsrk9CVXdyhH
X-Gm-Gg: AZFdTZdsKVBGdauV/Jmf0Kg6XwmzpdL6anhpU9xKY0AD0lNpcTTTWwB01Fo471h1aFH
	nJHjtMzZEhDQQX0PpchsUIgg+NndYzlYpmF3hWBE4HlVDmiyXr4ISAAeEJhwGI1IIBnreTr/ejR
	GlDW9KYmQJaw6xH5LSoOxvmjjkCrk62Yqh/s7hUtVegTqSMyXJV1DpPFR1PPCszEPeM93nHTFwa
	VzWOe6gLrQGZLsgM64mJkDIsiE6V6P50dpXjb4Ff9OPNdNyBZkJhVaYIgRjXBuXiBou6257KQPu
	qPBVsjh5rzta+eR0IBUnuQSycgvYHod9XBYkwcar0SKgm+xTAnirfYVEOJeC9lvHQ42wdWoWuLu
	iL5xv4SrZndcCIYvdl4fC0EA2sx7Uy2dyELLFzGPBgTVYB6YagrSGxHh5ryxORS6ycOkSnSyQAA
	==
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709328eec.18.1796145864540;
        Tue, 01 Dec 2026 09:24:24 -0800 (PST)
X-Received: by 2002:a05:693c:600c:b0:36a:1bac:6bf4 with SMTP id 5a478bee46e88-38570451dbemr41709287eec.18.1796145863857;
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:23 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:28 +0530
Subject: [PATCH 8/8] pinctrl: qcom: eliza: Add gp_mn pin function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-8-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: 9oVsevMkiblAg5pu0fU1NgTG3N7-Lzmj
X-Proofpoint-GUID: 9oVsevMkiblAg5pu0fU1NgTG3N7-Lzmj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX9NoSvRHu22wC
 sVz9nKzlXyQ1DFfAkelHsTJamsiWZveN8vUaIIMAdULzGQ6+BjhS13nbGFvzJFOWXdYUFbfzhHc
 QN1ndQkkXCq7zfsWZu+RfIzszOfIFvR+nOpWM1Kl0mdxp+7q2rapNOIOHD6At3rwKflMU0sNRkL
 uE5hMgrlpIlnTG2lY6ns1TT431hzE0+9Q2nFoVA4ohJtXQDZkKpdnqr7ntXjPqJsjCnhIhNjDg+
 amhNY0YlrRPQziY3nh/Dt6hT3wN9/3JVmAmukxiRtLBdmuAtVcynL6t4APbjnFfUKqJHc1sRq9M
 +/KvpO9rUshxTQXAjIW+5ZhDMym2WqohOw9NcfSsKqmsxXH/y7C9JWgIc3SNgFRDhxzSgNRqE5l
 UjAnpN5Qz4ppa5xXlN5lnwZgwn28EuFNHkEyzSwG7hOpDk87B/hbc0/ivGgQm977OrVJwwtIp8F
 cRbvz5tUdLFL9xUg/yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX4Vs3cq2TmdGV
 aW4JMJW5MkPImoxqH4DVqEb4IBdAxdUQrCTikbVkoWhPK/WUIvDa2y38WLnFKgINrSUepSX7jpI
 Yh23wefO8y1N3T39e0sATXEe1+Q/UqQ=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f02c9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=G9FeCTx9c07n9kJhWoAA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function so the GP M/N clock output can be routed
to gpio18 (mux selector 4) on the Qualcomm Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-eliza.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-eliza.c b/drivers/pinctrl/qcom/pinctrl-eliza.c
index 8e1f67864872996786613de5d42d5b6ef308b2e7..51e93b7b9534061836f947c7dec7364d28d9e1b1 100644
--- a/drivers/pinctrl/qcom/pinctrl-eliza.c
+++ b/drivers/pinctrl/qcom/pinctrl-eliza.c
@@ -487,6 +487,7 @@ enum eliza_functions {
 	msm_mux_gcc_gp3,
 	msm_mux_gnss_adc0,
 	msm_mux_gnss_adc1,
+	msm_mux_gp_mn,
 	msm_mux_hdmi_ddc_scl,
 	msm_mux_hdmi_ddc_sda,
 	msm_mux_hdmi_dtest0,
@@ -754,6 +755,10 @@ static const char *const gnss_adc1_groups[] = {
 	"gpio40", "gpio54",
 };
 
+static const char *const gp_mn_groups[] = {
+	"gpio18",
+};
+
 static const char *const hdmi_ddc_scl_groups[] = {
 	"gpio6",
 };
@@ -1245,6 +1250,7 @@ static const struct pinfunction eliza_functions[] = {
 	MSM_PIN_FUNCTION(gcc_gp3),
 	MSM_PIN_FUNCTION(gnss_adc0),
 	MSM_PIN_FUNCTION(gnss_adc1),
+	MSM_PIN_FUNCTION(gp_mn),
 	MSM_PIN_FUNCTION(hdmi_ddc_scl),
 	MSM_PIN_FUNCTION(hdmi_ddc_sda),
 	MSM_PIN_FUNCTION(hdmi_dtest0),
@@ -1382,7 +1388,7 @@ static const struct msm_pingroup eliza_groups[] = {
 	[15] = PINGROUP(15, _, _, _, _, _, _, _, _, _, _, _),
 	[16] = PINGROUP(16, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync2_out, mdp_vsync3_out, _, _, _, _, _, _),
 	[17] = PINGROUP(17, qup2_se5, qup2_se2, mdp_vsync, mdp_vsync0_out, mdp_vsync1_out, _, _, _, _, _, _),
-	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, _, qdss_cti, _, _, _, _, _, _),
+	[18] = PINGROUP(18, qup2_se5, qup2_se2, hdmi_pixel_clk, gp_mn, qdss_cti, _, _, _, _, _, _),
 	[19] = PINGROUP(19, qup2_se5, hdmi_rcv_det, _, qdss_cti, _, _, _, _, _, _, _),
 	[20] = PINGROUP(20, qup2_se6, _, _, _, _, _, _, _, _, _, _),
 	[21] = PINGROUP(21, qup2_se6, _, _, _, _, _, _, _, _, _, _),

-- 
2.34.1

