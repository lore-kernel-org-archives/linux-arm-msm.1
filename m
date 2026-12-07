Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637080;
	b=YewkTtIRchq9yNN0cGunUT1hV6NYf5A1yST7O13rrmKUT8HpMA+7iW+YFSw6lb9lygKD
	 h8+M/HBLeCvJPdGCb5dfwz4V7YetAP56MbD0heMkkW3sK+2nSwuPDhX+gn2rzPPwMC28e
	 lOgNM+2PYXVGm/x62b7DpOXTr9BtZYN1ApkIpR/JoAuB0qYqxskaIXhoxUvBTM725Bsig
	 DM5mm+DW1KlSEVOwOicpqVV4t6zULT1I3++dJ3daRSApCNwx1GlM1q0ML17efJDjncBsk
	 yo+6E14eLvB4wlHmuOyOmgU98eLJ+AVlo7rpRxjgeklgTpDyWX9aOf7SFVMDNu63Y5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0Nhb8I1SXfiyRZtSRvlu3aeEtcR4nQT9mNyA2aj4TeY=;
	b=uYCP47OWDfYZzp5qU1jyiYfOMyqVp6y+FbFtMFdpiONbwfwfDIwzF+WzipqV3ptIMUpM
	 Gb8TgypEaUAQ7wIDaGcfWWrAIZ/+7AHZ2utO7Oi2pQhV4f9i9J5WxqBFvKErAkkOUalhd
	 SDz9eHL10wW/11Z3cJO2Kb0hL+xBu2BNStqjFhO3zLlsauMshCTYpTNSyI9F3bEdZYxaW
	 bdPKRFVaLtq7rHHsbqbFzqKz1BuoBZT3FQRS59F1BAKjxX2SjCb+l475nNiRm3pkWRmsI
	 0fa8Bt4K7SOFj5R828so4fuScuS6MlbBq+DwPu7yGhTeRHJIOjLsTbG6mKHfdoqpW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kH3e93CJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJFIrkdp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399B0606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kH3e93CJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJFIrkdp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jt7V2933016
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:51:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0Nhb8I1SXfiyRZtSRvlu3a
	eEtcR4nQT9mNyA2aj4TeY=; b=kH3e93CJV26urtPHiHzRfRBF175urdknmmclyc
	Bsiveix5D+7n3TapmzzYTpDNU050E/qoX+SHzvRIelUATxpBK345h5xoBNr9zleY
	RRmM+ChRS5qoaO01mmztio2QA2br11wkfrH4VRcC+f9xSeZT1M2FS/zQxcQD84XQ
	/hCjmCvxWBQBDFDOecStHAbW5hlru1cAisb/PJUmcxop/NogkyajIsqv40Z3T1TS
	ljTLxd4up5yA6RQgDoNW01Xme8YTAE2mDMZKQ9Nv7rOIHdHZzS482KtcDvGjgEfD
	RUyi62wcC4zpTfvYfdR+agodtOeE71GUgoU9zGNVnqaitYTQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6wsj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:51:19 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso735003a12.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796637078; x=1797241878; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Nhb8I1SXfiyRZtSRvlu3aeEtcR4nQT9mNyA2aj4TeY=;
        b=eJFIrkdpd3KlsM92j62gO9z5/4ZVXniFBi8rnwlV2doODX6BKNME4AQTUuccB2EPXg
         Q57um31rZSfGmHFeuvESYMFkaU6X7Q8VtdR9fH8j5uxCWyKXpN/ZN18XlS9cyCv8r4JE
         r34cZqr47vkhVfX+hwwLLuWkGHcwjmTJ/C3vmtGMZQ08MaWw7i3YbX68IqXT32lICe23
         rgqtMNpXexcyJXIigxt++fvywZHlVweBUgZypRSWi2AyE5f2HW11FsjhebI9zG+o/NBs
         ADsAv6+oH+tNEyurHzAimb4f6Wknl+y0AZ9LBv/wCCMJzBhJi3vPwMo8K3bVLZSWc8Fg
         gmPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637078; x=1797241878;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0Nhb8I1SXfiyRZtSRvlu3aeEtcR4nQT9mNyA2aj4TeY=;
        b=ntYaW8IS98TF46dvyf87TumWIXnCrMpjPC+fmx+rKhaprOjkKV63IuVp+m6TtneRYt
         AL4ivOWxGMawLdCgKeJe4eV3X4nMvA8Mo3myYho0pcDupVBbenCEzGR7Lk18U/JQBvdB
         k/ibnQTmGtt0Iw3GpO7aegzGCgoukvYjedEXQrHa3DS2ufcC0RU9oLkMtbvBOGzQJafE
         xM4etmR/jz52/EW1SCFCbNYNkai1uOHRFLXm88KxcH1pbpGG7uakiv6K0uj5C15o7Yas
         xMpBzuAgb+e+FltQEaLZLFzRbfk4XqX89RmxFMNSg4ibYgDy8yDnq+h439X+CIJDiMmt
         G3+Q==
X-Gm-Message-State: APuU4Z/MHjnzBL7VvMYvzdxhyOHlCoPoVmVSAoKxfDswc7kGbsLJXpte
	Ypeuk2hv3Kpcf70zNktt4Uyp8GEmcFNbl4kiGWfeExLxLl7g9KGHAohZplhyFIseA3ILiDJY0+g
	Z1SscViVsY3ZcYXfB9IBw1LKoOF1tw7yusn7pQ7RaA4AZLJQA36rWTx1S41eLwULMncbh
X-Gm-Gg: AZFdTZfQRPYSUHKUooo088fsbqksDK03g9Wti7P2LF3crutBIn0frHJT0emtdTZfv7v
	KN3aB4zD7zlJfk292qUsck7+fl2geFlXVwc2rk48IdRvKfTL71XUbNkrVJSo2GpFoG2rTJ3RmrV
	nSLg+zUqXgXH4ORSH/GtzzKJVbvRsEhumDejFwET97+8e3GoZJUHq5Atou0ZHGVJp/gBxy8hUsK
	TEsdDKbwBESJfYacCnYHZ6y2YHDIve1utjJl8WRyD7nVT2IQCpwwHWnMF5Nz0AoNu8wd05HIxTn
	+dVuA9dBENfF8OZY5/eKIMp/4lG0vUMx/5Us9tGr2jIFA5QiLjtcfA+56ntCCIMt+q23dP17ZoG
	HGBf5tE1FFU9KF3HuDK75h4LS8DK5HVDs0TNIwzIT3TVF7K7PeTjdtneGbHDGiTwxFZ7/9AqUiy
	XCd9I29y40DFZqYsAsLnoM8LbZwCTJyNR2yhD0jk1r9PtrzkNmv83woK+hXXR3RwLWMJmzJQ==
X-Received: by 2002:a05:6372:458a:b0:414:1abc:6eb4 with SMTP id adf61e73a8af0-4155ef149e8mr10872614637.5.1796637078128;
        Mon, 07 Dec 2026 01:51:18 -0800 (PST)
X-Received: by 2002:a05:6372:458a:b0:414:1abc:6eb4 with SMTP id adf61e73a8af0-4155ef149e8mr10872590637.5.1796637077619;
        Mon, 07 Dec 2026 01:51:17 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12336d2cbsm5040235a12.0.2026.12.07.01.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:51:17 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 15:21:08 +0530
Subject: [PATCH] soc: qcom: pd-mapper: Add entry for Kalambo in pdm domains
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
Message-Id: <20261207-kalambo_pd_mapper-v1-1-21e8022cbf79@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIuBFmsC/yXMTQqAIBBA4avErBNSoaCrRITmWNOvaEUQ3T2r5
 bd474KAnjBAmVzg8aBA6xLB0wTaXi0dMjLRIDKRc5EVbFSTmvXaONPMyjn0TKKVWhrOpbYQO+f
 R0vk9q/p32PWA7faO4L4fVPTnp3UAAAA=
X-Change-ID: 20261207-kalambo_pd_mapper-3ef3b3d113bf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637075; l=1214;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=3edFxD5/VjlLZ2/1kI4yfwe+VUcTC8AEPnTCcQEyzt0=;
 b=x3yDiABULCek4DEq3dtjKvuzjlCIMfB8v1TWqcfrCrPqkr7dMinLC3slSJQ3XLhLdw3j7aZ8i
 gPzDhaatRQzD72t0M9E8390KmIs+4hsYRoMMcRwySauoWTaYe7C1wEp
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX6WqOFrp/MX0s
 8KFCGcQAHpempkt3xkBWzcbaHXuAwOwnqdE9h2pXzQ2y/bNHErAP+t1r+SlmmMxg9EXRd4Z4hj6
 WNPGR5KCtsF3q3A8HvBVZT13jLE4NJQ=
X-Proofpoint-ORIG-GUID: 4xFxpYSAXsjMvcVKcdPDc_S685JXEMK6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfXxYGjElPJ38vZ
 ftZqjn+0lHkjhx2H8MpxIUmZDPVRX1NRLi3MbF75tVFv4y6vy/XOFuvn6xksqk311xX4TVE14sO
 K5PB93hUeHgqIaye+mr6JvTfixOTKNlCaPEexnjkQSLBultWszycHJ+Cv6hFCREoaRA+EPs3Pmr
 I51oV6eHj01z8jmWuoq8AXhPNo2FAkXg2Kky+hytfGidf6A/4PmmjJ2sCrvtwYL0xFqh6Otny9e
 +wkdSicObzDsffOTe9lO5QIwZ/034UrI+LgUV21TW0MKUgTPbmNuNNnbKg9Mj5q+ZxfvZySLq55
 /Cx/RPWSHjKX1LpbyVUBFZNYyuozXFL+eHpDmD/RFDa8CwHBENLR9fRqOdmicVFgDbEi/qDWCpk
 J744pm3q3Iits1NrLEFB7e+cXu+/JZAxO7Buyya0G9tSLmMGlrydiXdcmhut6Hyrqf+UteOQ8uY
 pu+Gt4/AUU9E4qz6JqA==
X-Proofpoint-GUID: 4xFxpYSAXsjMvcVKcdPDc_S685JXEMK6
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b168197 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WP2JZbfsyk4zqDZuTr0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

Kalambo is a scaled down version of Glymur SoC and can leverage the same
pd mapper configuration as Glymur
Add a compatible for Kalambo with Glymur domain data

Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 0e2b7f4607da..4294a38ae201 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -653,6 +653,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,glymur", .data = glymur_domains, },
 	{ .compatible = "qcom,hawi", .data = kaanapali_domains, },
 	{ .compatible = "qcom,kaanapali", .data = kaanapali_domains, },
+	{ .compatible = "qcom,kalambo", .data = glymur_domains, },
 	{ .compatible = "qcom,mahua", .data = glymur_domains, },
 	{ .compatible = "qcom,milos", .data = sm8550_domains, },
 	{ .compatible = "qcom,msm8226", .data = NULL, },

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-kalambo_pd_mapper-3ef3b3d113bf

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

