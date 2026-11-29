Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939771;
	b=x64qTdCY3CzgNnUNI4dgqgWV8WOCDc5qR61N8o2ofYVrTppuLNz28KaT3unzOQAHOUG4
	 BfmeM8Ql7YjmR4xdE+OkrjZoOP3I9L0i5pUfN8DP5o+yDSxUY5m9VI8OYpynueluO0xEl
	 NTAH1UASlEtwF6ri8//5Q8O3hlVkedY43ID+xQqucWafjh+1V83d5irH0WJOZPBQfqj8b
	 5Up3M1irVSpGeGSO22m+WAeEO54udB3dZzSO1caY1GOML5+0UEZh2IzAHiZKME61dudHe
	 pFKB8lkE37BJG2sQZCdnvOIL6TK5Vkn2pBSTsg+pbrSyiNSlbuwu9plBmSOZKiyN2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939771;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
	b=tftZXb8gSNGksSyjMDh56M5HEk1hl9kNkntxZHkZZP7e0HfqNFdEFsKV/kS9WaAR1Ab1
	 MzoLRvcA5KZyXTWmaGy29ajKVZoaA8HVRIrswNVS4c5J1nnGu6Qgyj8xt+Kmqloaja/60
	 xwdM4/Zsv2Ow6SHvh3ILqI08Bt86FygGPbu+u8P7ZfJrQJjdaVl1WWC4F8W6ruPf+OCxm
	 yVRq3q7ihmYkoHZEmB+UaLSBuzjv8/AO7ex28sx3khb9oH27sU5T/GR0wayO7OAj/gvJY
	 4GkDflCffpAHDkMW/9aDSUPtoIpvF5vmnEHAvID9bMhTMpzps6hwdoRq77rDFKysJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNpR9ofh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOZw7wqw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA114606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 08:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA114606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FNpR9ofh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bOZw7wqw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4ISe2315497
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 08:09:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vUoAb3goy3xj5VhXsMLl0f
	G4sIHp7YiNz4bC0UWCNQY=; b=FNpR9ofh4xKUiQCJ9I1T4RFvblLDSgVfOaE89d
	CZmMfUYYcfpdbmA5WLxXQkecudlyOSdz2cYBfnrRcrPejHIiXw/+Zc6aOo0K3yFu
	Kft3C7iQi6WHz0JfY6PEex7nX0q95QAEADl8WGpkhqudgAY0MWvt+a3UrFlEQrBu
	v62hBql+HTl/AenD1JtMbhyhJG7JmM2gLppDPffXCtrQ6vB6gHw7D4ZQ23iRGpDx
	soFHEIYH0JSskMcbkAp0wM58fcbIxASbPyvuhAZPT7wpd3RjZnBVxt6etOOfuIiz
	HBeqv6eZjPUPIFeCHSQtVAYi7hCRKTCay4c7yPa7xMy99MXw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7pj2tpkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 08:09:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so986777eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795939769; x=1796544569; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
        b=bOZw7wqwDIyuRGPR0lmUXlzgbjHxjAUJkqdBUXGa3IXT08BDlY5HjQ15rHrBql6t/V
         b7RTkJlyVoQpfAScvgAuDhokzj6R73ELTILmDcaZ/dSvR+wCu8zZvPeiJWITo6IMH1F8
         2hRdP4yqATGODqRD1rgsg8Ax6/CYbtgTguUqCoauSjFGSZx0TaDXctHCqTq75ad2UH3X
         4pt5uMwXNfi6oICjVPb3iqTzGupYQICBLFCXdm/YCAde+V+7NUtc2xV+dgzvnIGVCG12
         vqtsB9sw+83ZwKm4ZK7DBnEcr9uKkT/+YWmMhA5fSj25Qpw0SIsWq0Fvns2Jypm2pHHC
         ZzpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795939769; x=1796544569;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vUoAb3goy3xj5VhXsMLl0fG4sIHp7YiNz4bC0UWCNQY=;
        b=yualC440KBdANpexDE7UpvNx4qbH43yvdSd23tKtViz+PDEVoZkxCMj3nACFeC4mSo
         ffNsWZ+WWV1i9CvfAzYtEDrqM/Z+/xYgKb2peCOOIGwF8e/j3HcPDIDRGT9BBQBFDFgr
         e4QTheMNOPjoWkx0xRTXZwYJUHxFQQZlSu7ucNnX7IToZy52wFA4SJZN0YMz/qG2HaX2
         THfauoKOYGqAcxwc/h6xONvXap9ickBbLbgMwq/BtCtmRZUESNkao14HjIO2UeDU8KBE
         1H4KcE6uLqxcT0PPUcxm9mWfI5fULbKpRKzNLLt62qoG0cW5soT6mQz4W2G7KjL4gN27
         WT/Q==
X-Gm-Message-State: APuU4Z9oP1X83GZuuVFDksfcddJK2YJBxHbqhvHOK0jmurmbnJJPRGK5
	8DPRZyfFuayPN5Q9+8lp5KYn3XmSzae80wW0+m86DLOqrQqJbIUe1AMSAqCDZWA899EIMD4MP8i
	hdsYj3G4XSapnhljqPp/33Ve3qaKuXITL2UcVHeoc3Rz1uyNRSzsocZTfEVGVrarMoLnO70Ocld
	rj
X-Gm-Gg: AZFdTZc5S89kGTniegA0UiIlZxQIdiDMtdWSOcFjKVIxLC7ImMgv56Y0DtF5AVR/VSI
	jjOSLPUP3pOgjwqWI5h4+6H4bRAn2N2GZ68LcgLhLrT6etSQCjwUnIdfmANUmowpoKeLqzUUWX2
	SqlhXOpVeBZ1b/qZrzdUXT/dpg8QCYHCm+S0Esr+jzu/7XlgNHsEK9n+HWOCDusiOlusgYUnFxs
	cILQvTK2OV1jQmmZCInXe9LAJllb7SiGnrUA3Ah4X571Y/1zMeFSAiKRCD/5Akum/Hx5SMFILWA
	SSdX3QwEysQ8c+u/XVGkTM2c89xDqNOvwWGOKrGPvHSjAjNl1iKbXHqF/vl81u4IJtK0zDQ5i55
	oD26rh0q/Ju8AjtLBb9BoCdIBx5mqs/dYGbb1SAY3lFx9PkCVahnUef8VSTIe9fnDQmlPfuPRrj
	Q=
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id 5a478bee46e88-386a1ae6d5fmr26595685eec.36.1795939768573;
        Sun, 29 Nov 2026 00:09:28 -0800 (PST)
X-Received: by 2002:a05:693c:414e:10b0:386:a1ae:6762 with SMTP id 5a478bee46e88-386a1ae6d5fmr26595648eec.36.1795939768021;
        Sun, 29 Nov 2026 00:09:28 -0800 (PST)
Received: from [10.213.101.15] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm93178554eec.6.2026.11.29.00.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:09:27 -0800 (PST)
From: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 13:39:07 +0530
Subject: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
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
Message-Id: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKLdC2sC/yWMywqAIBAAfyX23IIKFfYr0cF0yz30cimC6N+TO
 g7MzA1CiUmgLW5IdLLwumTQZQE+umUi5JAZjDK11sbi7OLhcPcDHqPg7whaP1DjlDKhCpDbLdH
 I1/ft+ud5AVvvAE9nAAAA
X-Change-ID: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com,
        Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795939764; l=1848;
 i=pradeep.pragallapati@oss.qualcomm.com; s=20260911;
 h=from:subject:message-id; bh=QpnpF0LFV8qyQvzVLOHNtapQIw7cNmi2AZi4o0z4yAE=;
 b=sCX+yFHD0nVR40PF0sKe0HUxBoGCTg9GqzkJRE5xghzyrZK0EHgpMwEZkt+8aBdt3tdoURf2/
 SOKCA659F9LD7N04XhpEcMQKS/fZ9Un5QfT23P4LiiQ5GxwqDztqpM1
X-Developer-Key: i=pradeep.pragallapati@oss.qualcomm.com; a=ed25519;
 pk=uyRUsge8nQMwf3iW/e/o0U8z9nWLCMm1MGKxEftztic=
X-Proofpoint-ORIG-GUID: Lx0FcWlep08AGkRlr3a7qQdfSyqHpNs1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzMiBTYWx0ZWRfX7TePiutFgs/+
 zaxQr0mF53ty1IS6fe2Hj5kHF6XEeuNHpIuIOYQcEgJZl85d/RyjAECVHDsq+BimFXjCoSdc/rA
 pRRZngNCcCyD2XnWdv0oqaKyTM19/qQaQiSjIAFs8/VSSpyyAFJREIRUk97X4DifVO3+2rREJZ8
 jbkUxC66aEt9nbRQVIGAxZNFjh8dgiZvcArhIUiQWr7OfVeC7FMrDOc2UkOVYiujYxOFbW3O3BC
 CLixO1vNDpG/oaLCwjToEcP0hUf81qJrsHGXRzI1BCM/f8Y1Lax/o31qx+xcNKA+QQnNiPGAweZ
 oUwOfEgVCerHV+eVJIlGEXbXnFdHoKZkl7suJARgW48Ok8v2asbABs89Tr/GW6hYHdB+bt5GH1U
 rKDzgVdPofCT+rsydmZZBsVLJkbx4ikHg4alB2nER1ucJajpIlMzSbJxdOHUrNr3PiY36QfnZwM
 YnvlE133wPRzFbKGVUg==
X-Proofpoint-GUID: Lx0FcWlep08AGkRlr3a7qQdfSyqHpNs1
X-Authority-Analysis: v=2.4 cv=VI5IDNPX c=1 sm=1 tr=0 ts=6b0bddb9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=WMGrXc7_98sB_1a2mqsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzMiBTYWx0ZWRfX6Ou1tW3OSDJd
 Rn4JiRcLDvwHC/zo9/cR/nkYoiw5M/wfbnMgEQWknjTXQjgDWqGxuqTz5pr2kXq8n6UPoPDtzuD
 Optyt9m0lVSoM7zhOW8HXxjVPI2nV1o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 phishscore=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290032

Enable UFS for mahua-qcb board.

Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua-qcb.dts | 18 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/mahua.dtsi    |  6 +++---
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/mahua-qcb.dts b/arch/arm64/boot/dts/qcom/mahua-qcb.dts
index 16ad42466fbd..3cff546cf3b1 100644
--- a/arch/arm64/boot/dts/qcom/mahua-qcb.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-qcb.dts
@@ -28,3 +28,21 @@ &tcsr {
 	vdda-refgen3-0p9-supply = <&vreg_l1f1>;
 	vdda-refgen3-1p2-supply = <&vreg_l4f1>;
 };
+
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
+
+	vcc-supply = <&vreg_l17b0>;
+	vcc-max-microamp = <1200000>;
+	vccq-supply = <&vreg_l12b0>;
+	vccq-max-microamp = <1200000>;
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l1c1>;
+	vdda-pll-supply = <&vreg_l4f1>;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d..9478a0b5f178 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -122,9 +122,9 @@ &gcc {
 		 <0>,				/* QUSB4 1 PHY RX 1 */
 		 <0>,				/* QUSB4 2 PHY RX 0 */
 		 <0>,				/* QUSB4 2 PHY RX 1 */
-		 <0>,				/* UFS PHY RX Symbol 0 */
-		 <0>,				/* UFS PHY RX Symbol 1 */
-		 <0>,				/* UFS PHY TX Symbol 0 */
+		 <&ufs_mem_phy 0>,
+		 <&ufs_mem_phy 1>,
+		 <&ufs_mem_phy 2>,
 		 <&usb_0_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_1_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,
 		 <&usb_2_qmpphy QMP_USB43DP_USB3_PIPE_CLK>,

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-mahua-qcb-ufs-changes-9cbe7a002d5d

Best regards,
-- 
Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>

