Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192065;
	b=ESkQXh8LSBGMOa68OjmAmsNu/nNBL+4qGNrjgr0kXtHJdA3rlkJmByHUhEflsDO3G2KV
	 0YAtH0QnvBN1HQs0NRT+isBV2KNC7OfYGGjtSleFLFmKI3Z4h/PVT6hMJPu5RlPXZz49d
	 Nu9oVjzmT8AjmqjqMwY08gwslrBYiKsAC9ZNfe+0l0SJR4n1bIVJiCUSV20GOhRdAetgM
	 43VLJ10qHniwJ1AjbLKY0F3ddziKi5BwfTZJ3sy72dXIlZVl1Fa/Cl9KNo/S/7exOl18Q
	 nbIaLZbZ5pmOukkOidx9YFmgXHRKR0LXEaE0d78ATZsj/CIa4Xza3onhrqDRm2QW38A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
	b=ujn1AUWXZAz6o02jq1R01hzDZtFCJtLYuPXApI6RnvA2+h2EP5Dal6pjUd7qtd5fsSw6
	 eOo+llumHi+QslZCydQMoHTYMlSNRW0YobbwTIlN+Yw4XPSb/yXJR2rviXOQ9eOLr8tJO
	 nuL4uf31o0nxxLhA6IJGNLhVyPPYVr18fe1L0ykSCkY2agv6m/mRece2aaoBW6yxcYTz3
	 iVx0WeJodJ1oa1L1QXBtlcwtaOTKl1LS92Vrl9nlgXvsFFasoeQq//IzXzSz4Y3n6Rjf1
	 NfrSB2ObqkzBJsGTX5qQJ39+2JtwSWWOxs1JlskbvtVmn4yl4iXqWaw760t9pNBhD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DD0606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DD0606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pGg6wu+l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xdo8Q3FQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uC5X1675519
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=; b=pGg6wu+l0Uy1xej+
	UlQOySGEAbe6PSI2a38E4hENVM9I3PAsjCGkDiqBn9pU4mn5xPMhqtTD+y5S3n82
	Maboy6ScbH15dKXzpZ/ATEyzsC6iie7e07HEYrlRibxKe+3rLvASwtypcUEOPl7D
	Ui/rAoXXpspyvg/vzkVVKDtN/M6wEPi4ZPBZJUO/N8GwE2Y73/pzX5EACeCNr66+
	OJmOpRh+xI8vz3mc2SZHLBJByjBF9mqN+Xg2dPGiQ5WfmIetg10LlgEs3CfWOyvN
	CI+ul5gXOIigxUYToc+EXDV3lYwtvH3NEckcymy/A0jhNKOXeo7fbdUxnRsVCXPR
	2/bWRQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hajm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:23 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3847a8f4e77so1707032eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192062; x=1796796862; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=Xdo8Q3FQ7UG8VShEXRjSumxVowJsKI1vzrQJxE0IKEqYl2PxVxForeCPY/gJDDqGp5
         a750m15PjTzFF9iB8nIyMez0q4kud8a3AT/dcftN+LxDNopIxXOsKuKS3Wa12zR0xWMN
         9/Mdtg/jrqFcJoZATZBhbZR4W9EcrzFihX/EP2NXV0rPM/pBPiSDg29MTvLEjviua3pT
         BS73XfEt2bHP9EwsjSu/P1FN+I0h6vg8ZZIE8+7kBLf3Ev+I0eZjL645JbF+qR1viZ5x
         srNqz4p9aXaoXRCeibda5tZUt5sbWbqXJUtePmgUQ8xWjbSEtkbR2RT9vFw9Mw1JGZfg
         lbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192062; x=1796796862;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eGzWpfnkkdX/w0vW8+lOnowuqu1VT+xj/UzKWtNbbcE=;
        b=kH0tv+FS8Sv8qo99xu0xclF+LkHtmiejsF5E1El5gNyrYG6lS7bjfE25GjqtvwwxpL
         DSfjiNvIup9Umfz8spQL7VgsWqPwcbRN3cDr/5p8vh5OwIZxSW81RBMpEZD6dSywz5Kz
         UlO24gMM93Pj8BD1/9em//3pN+xGvbuiwSOYkD7p75Do3OHKKhAKLvoMM/1Olxh4k6Lg
         hTv7z4l9bBFHlziVw9NtNwEB+yMTC+WeU+ZPARNd3xhZjf1YqCRzWHb5AfuEjSCMjrK1
         N7pCcnlMrVWF0bsIq1rtSTtDI0dGdiHVhwvtjtlP/5UiLkZ4K7zVuqCkLGMztPX88Zew
         mkcg==
X-Gm-Message-State: APuU4Z+i/Gp9thGmJr+j0G4wzaLkgRK8zjQOkyPWZUTvcXRrthYNTdFe
	mc73Y0+muLefZkc13ZDiiS8XzRIBLDq4vh9B6Znc4agln0fNoAL7/lAAr7s/FJyb4K2T/sgPnet
	0bG2jfQFGOo+DRlirzzZHfO31Dxsa46/An+aChaJ6daYAsmHHpAWupQN6vGBwba2gOUYy
X-Gm-Gg: AZFdTZeyRknt2qsNk6s/HvYUByYVgtDDR5XV/dE+c36SUERwrXN8VtlakfOZFf8jVdn
	bum2xlNvqmf1K/71f+Y92S1kOcthOQjOnc7kSCrg3u7RAaPqx418RV4qWdBOAD8X4sZFeoMBEN6
	1Jo8oXY1zE8ZJFmYgvq3xfgrrf4pGmIfX4bM0OUh8AP+BUip4KS/nOcVNXHNFTEA9oxu5oW784H
	WZ1QS7kmTRBt7WhK33gU9ie1V40LT5+OHtg6mn0DO7uEKdw16T7OqiogZ+JqAk40FBENZ2+7kDq
	coL9NqSqWBUbm2P4D2w5A39HUgVMyXwXoQcUiDDK/NiCxWB8wawalvgw6OUZ/zoxtG3EfHRENDg
	ThBNDf9Sp2xGUK19L5xr5vQsEHJrwF64YUiETW+p8BB1rB3WxJNVPYwVXMLL+FlUH1xc1T3PC
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679106eec.0.1796192062035;
        Tue, 01 Dec 2026 22:14:22 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60679052eec.0.1796192061383;
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:21 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:04 +0530
Subject: [PATCH 2/3] power: sequencing: pcie-m2: Add QCC2072 BT PCI device
 ID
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
Message-Id: <20261202-b4-qcc2072-aux-v1-2-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fb73f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NI1D9o_0yyRGku4bACMA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: K0HJ5SMM_JHD7mJwlUxC2bxq5lCm2mMf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX7jvjB21SJ5zQ
 VgBnfPzwu/AOzWZtD3Sx3Q0ojSHdZ17xA+vcz8EATxa1/7/WrUyY0KIJ/19Tu5SFXMbuTfnyfJp
 Rg4xwibNfL2XzN6p2eyOePJwt2JXVcM=
X-Proofpoint-ORIG-GUID: K0HJ5SMM_JHD7mJwlUxC2bxq5lCm2mMf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2DekUuQkdnUU
 M8biLIYRnBAPyUcxihvq+EBLJwWKRKpybcyAtuRIz40ocSRMw4Ttay1aulN7Klw5nZ7sotq4M6N
 s6GAehjM91UNz3n0/YMAwlkGN2JxT5RSzqCUoknKJgP9IuE/nVHYL2DywdxYG73bknvRi9UbiYj
 9RJ15mZA5XfKUiZVWJjBwi9ogPrp4QHZfKmrRtE1cU0zUH+ZkfKpAikanHlroPAl6qbeUGj4NGn
 vSOJF+nTjAIzEYtFvmL32yaygZSv48nHREbjqi4COcsD8Cp73zUk1Yrp7A+WTrULGhx8M7/TfiS
 AqOxXjrA1rlLka6fY0Z1FkBZcVPelGtGHrbNdLowxbQ0RH5VDg4b144iXb0Fac/x+1iCTuVMpsv
 CDe6xWrE0C3OLH3oyKrUHAQh3mQEV3Od8mNx7Xv5+ELYIGWjOFEcYx+O6mQ6tsP3YES8GLH9XjH
 vsZzyjTJkx7nfG2bgSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

Add the Qualcomm QCC2072 Bluetooth device (PCI ID 0x1112) to the
pwrseq_m2_pci_ids table so that the M.2 power sequencer creates the
auxiliary device for its BT interface on enumeration. The driver data is
the auxiliary device name that the Bluetooth driver matches.

No devicetree binding or compatible is needed since the Bluetooth
function is instantiated as an auxiliary device and not as a devicetree
node.

This is why an earlier version of this change, which stored a
"qcom,qcc2072-bt" compatible as the driver data, was reverted: the
compatible was an undocumented devicetree ABI. The name used here lives
only in the kernel and is not a devicetree compatible.

Link: https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[wei: rework for the auxiliary device based instantiation]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 3ff21fa33e3e..e11bf5a28b0d 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -242,6 +242,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
 	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1112),
+	  .driver_data = (kernel_ulong_t)"qcc2072-bt" },
 	{ } /* Sentinel */
 };
 

-- 
2.34.1

