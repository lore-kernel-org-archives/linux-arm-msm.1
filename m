Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194674;
	b=1EccevpmpG51V/5rH+h2AL/xdwek60M8qJfuiTADZanEfrTYctCZ7ZvK9G3NgIF5acQ9
	 6ZFS2WlIGoUMvvTRou/u0tCq1ixxpu46wCZmTc2dy3xqvg93oGfQmGonbL/brn7QhSqgr
	 oVowaj9vQAHhVql3pK8NWZd1BGtBEUGRNZzSeWkjE60WTuaWoShYs8GJxNI0YpaBvhN1i
	 nifvVvDjSXHoibNdINUhN78bIQhYmjF8RqsMf4mgBDjZ8aGmP/Fq5TdAhqN4Yuy9Fj0bE
	 vc+RlTeiT8UdO1htCftxvs9w+yMNMJwPsLjTxXuQIFiUv3yYhMJx8SvSjh86SHa0EvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
	b=GjbH+zF7vlYTPx7o/zuLtVNORm1nuySJHhRE4qOe7b0rDmfJJyIFYZlL7oIbLF3HjeF4
	 AZcwud/ORBU7/XYARxN29759E2iF4NZNAb7Ks4zEDpLDT+MA1LsOuS+Un7n/Y/0uziQv3
	 pFrprb8HAMh3Y2QEGUz+WqUPMwOmotpH2Zn2nKISWkPko+Uar6h8msuX2nQXwJS2+5Ye/
	 keEydVVmcJ9ZlK28vTNLUyA465+6gmWbVA3E0aQHc3uGT30HkwUBA33I59ktaCqYlhe73
	 4+C1BaXZwcB2raxmMY7mF0owpYRyhUw4aVY9vewyxaJjcMKEHXv9kvvzwQcYFfB6GCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="g/VH31MI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5JCdwH2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74499606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 06:57:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74499606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g/VH31MI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5JCdwH2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6v82382946
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 06:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=j1O2CaPJzO/YWmCJFqliBJ
	tMmiWFlci2tj3RM14Kdq4=; b=g/VH31MI5UI9yaupY/GMK15wz1MvPJzUow9KrA
	bDP/TS44qzen0SC7tpXjeXb64dGdaMuSCvGiUF73rJYT96Frnus5fJ0DYwEI74Md
	j6XpYGo5f2xaRfI1LlRPOjf+Wa6qb1wNiTh/PhbnAX9YH/B8Fx5C1kXNDoyfUD4V
	9iZUtHNvPEpZSEyTIzWXW09/VajbOXZkf34+ixnvUnDi8v3rWPRO5EitTJD4ltUC
	JY4kKEZRwbBnbqJg8IcifUn6YKiZjCau5YO0Ja/RvmueFeBzfVh5lFekSYSSHk4O
	XycpdIMjtf11WPoVHxOHJ0y457nFoPgj+pUhL35Rk+a55/aA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hy79-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:57:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso12627671eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796194672; x=1796799472; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
        b=f5JCdwH28MZyQ8QL9mcXo+sBLr4z+urdS1qmeY+kYwZ0CgvaMeAV9+LVMo2g2eTIRf
         gQ66CGQB4GdxdR6yuxOAv2G2hLcvC1CijlIHFcB4zy2UJBIgL8pD7BP7Kl+LpCfRMYfu
         SLdI6yz+c1rPDZ++QZk8/dmmff1gp5/4q9EnZAMb5k78AM5gHWLfhO3OXR29GwVbzYHZ
         fd3fkUHBbDQXV6t28bqdYBunZSWUZPEp3YJlagQ6TG3WO+J0FpEV/C2wWchbWFO0JXnM
         6Hrbe6E8Pl7uan6cDzKAo5I+5EIOjugQho+88CT74RO9RlUMzUvDCvGNLG/2nuHVOjQ1
         Hyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194672; x=1796799472;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j1O2CaPJzO/YWmCJFqliBJtMmiWFlci2tj3RM14Kdq4=;
        b=n/jxgNV1Uz4r1OnuYrQSfmNfbiSCrESCKKLCyYn88wTLA61CnbnDLUDVw3/FmvirqI
         +3RA+6B7FD2TNVmIwexxOtK0lIRI+kKb9MHZENqqre+nFQvLs600mi+4BiW4+j2SZqVi
         2y0yepOR1YnvQM8hHhLSub5h2WMAHDELD+CX6n9k1B2MDk7AG7fONHS9f8htMDYb+eY5
         zyHOYseuJuNLXbZQvLt4w2A5Zr8x1V3OkVhR+Kc7sfIjV/JXhilX3YwuY/tPiuqZx6Y2
         5c+jhFJtn5lOG1sq+D0+aNAMzJPPKCUokKnV/ySkuxrggCkX3niEU9iJNYx1luOAEi8t
         A2QQ==
X-Gm-Message-State: APuU4Z/olUGjR6aWywaaSKaaCZGE04VbZ3rIiZhawe0T2DGYX9EXSUTj
	UX5jN4lS9FEWHa+9W6JgVC5RVrt928bKQw6fd7izXjAtZpqDLmAEGyc2M3yuTGaPgDX0s3eLwot
	4PFolYlMQR4Oyrz1nquU/EMHZDQ+9HKqzuZUSbxT2e+z7l+EBXWrw2eZVzy6ttXcnA63l
X-Gm-Gg: AZFdTZdhLqq02os1u5lcp24LIVXPeFJICIhGKxQFhfy/xXPRnr1s8Fluieb8m7pS9KD
	CVu7rsqy8IG9vStYrXssEOPg6iZGDLlQjUHsW48oCp1SuDpYmVznDcqAQB431gTP8mL3totMCrq
	XQ/LaUEEQ7lllDa3tMc/Do334kmCxuG2dLWk+/4Tf+lU9NXBmwhUab1HRho+zFPQFUpQXB9E2kV
	dMJQ+zBLRNnryfN+unQDNyAdXJKtDErbozFIVha2sYTQWNFKsDKGwgF1bvwjYEhOW+NJiPFrZtl
	BNK/I6myDhxIJG8FUhtkd6Tbc4UIfOSxQgtjYderj5lre7lQFuuV+RzwrrK91pnCD7JCou///kf
	bJuy5osuqXJVeGQIEWhicRfH4UbOAhKj4SAjPENNkM8XmK8bX9R+leUURvy+bJVqf0k4LfQK4FE
	miyG8cRYF9
X-Received: by 2002:a05:701b:2901:b0:1b2:529c:5b6c with SMTP id a92af1059eb24-1b563e5cbafmr36350562c88.14.1796194671973;
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
X-Received: by 2002:a05:701b:2901:b0:1b2:529c:5b6c with SMTP id a92af1059eb24-1b563e5cbafmr36350537c88.14.1796194671377;
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm87788739c88.15.2026.12.01.22.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:57:51 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 12:27:44 +0530
Subject: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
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
Message-Id: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGfBD2sC/yWM0QpAQBBFf0XzbIsl5FckLQajLO0i2fbfDV5un
 VvnOLBoCC2UgQODJ1laNUMcBtBNSo8oqGcGGcks5hHLqm/VKDTNQJcY0lbmuSySLE2Anc0g31+
 vqn+2Rztjt78R8P4Br2ezU3EAAAA=
X-Change-ID: 20261202-monza_aer_fix-f4b277283643
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796194667; l=1224;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6y1i7fcvSSd0sxcaW64QCa5yoOtBrOrIINsCFRyrJrU=;
 b=6oMpwONyPyTvDFlNdH7TYnoWwH5YlsgARuEw5Md6Q//lshNRLmAyVSzo36zGxEIiuQMfp5OR4
 JvxiH/2ToR/CIGnrcpwmXcSbzG09sZMZljJcI3wtfadbMMp8Ggs23af
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fc170 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfX8AdQpZXMIMNJ
 VqcMwNTMovUwb016MBSp+PoJ9jCFb4e/5pnQ4biYPMiw/PYB9MWPnSUJcqBZFdL6xvpqISyVMP/
 23FK2yd98z9kfQnScW5GHkjmK/LjTDk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNyBTYWx0ZWRfX1gf6SDkmspMD
 jnimJEJ8zRtAS3BxoJDwJcIv60uCUwvwHz72XxqLvhHtI2O7pPtbl3pco1rYE+A9QtBSShZyS4Q
 hdO9Vkswvx+DTjl2H1qlf3TZymNdR0ovsK51FaW4BVcjTo+FxRPvyzZNtnrybVjnan1noVZLhAU
 jq32gEU7WxcDhWomzTqWuUdbcJ+I0lcrkpHWm8xd0FVELXdXn2Yvo4GOf8gMpqlWC4jcOZnAsTK
 w3MakdpmP+QmqhV/B4TSpGIUMtBzGCkRMSr8Pd7uIrSNwGNUtKlnMiBWxQymDSbqV9mlL+cDG6q
 xzVbd43W/JZhANTyEX/HPqjT6cBp+FpPsZnGvDkZHT6k9dS4Is7fcm3th9lRgh/CWOkR4lbspkc
 csN/nYpwdk2P/M4g+Ja+4joGfZ9L+aU2WBzQxeUA6eYWuw7Vql682zpVGjKWhRlXBpMiazMZHrH
 rTQU+hddJTGPv6Ay6sw==
X-Proofpoint-ORIG-GUID: s1XLbi_K5qRaffqWnqHd8_el74j_TOHG
X-Proofpoint-GUID: s1XLbi_K5qRaffqWnqHd8_el74j_TOHG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020027

The link between the PCIe switch downstream port and the USB controller
behind it reports a large number of correctable AER errors when ASPM L0s
is enabled. With L0s disabled on this link, no errors are seen.

Add the aspm-no-l0s property to the switch downstream port node so that
the PCI core doesn't enable L0s for this link.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..611e3c226d83 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -549,6 +549,9 @@ pcie@2,0 {
 			ranges;
 			reg = <0x021000 0x00 0x00 0x00 0x00>;
 
+			/* L0s on the switch DSP <-> USB link causes AERs */
+			aspm-no-l0s;
+
 			usb@0 {
 				compatible = "pci104c,8241";
 				reg = <0 0 0 0 0>;

---
base-commit: 0469eb7b78d21290b6f031881e69a9179e810d73
change-id: 20261202-monza_aer_fix-f4b277283643

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

