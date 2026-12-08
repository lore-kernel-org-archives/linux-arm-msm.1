Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761083;
	b=kyFHdUD4HJYLV8VwPWIEC2T/xCRkXrTLFkBqVYRfHZQHXfNEymI+OdGwt+AffTLR6I44
	 4HHJ6/OaYHPjTk2ZWR1Vm9xW8SNTjnS83ki/2vKZU7pfY6PYHZhfA+psHBbTKhHhC7gT9
	 Q1TP7LV1jvxK5CLqzTpwRbGIK6OxO7JOy1chbdfz0vxivNOSTQpdFSvIbsGVPjOp4/a2a
	 VPxh/39pM7qla9/J59HRYOug5spS6xZKfhskw8yYI4P7zaxi0J6KHNvti2JZwLf3LuRdg
	 vIZC/1LfQDPMftHnONamtoNXI09BXAO+8iphBVdWrMPTcuUJxkz/QTnzhbqvPHSFJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N6tg6WuXzPEffc+aEZJE07xZrviNn+60SdZssfqxA2I=;
	b=hUIe17zzerJM6JaApJBNAEjYHhg2c8fCMK9/5vf1OfLXgbJ23msMhr6Jvl9vxLeTpAk/
	 j/Bo43D8BszxuaQKvBZt9eTZknbpkDgkCQ+bMIQNhsUvnL0NfTOfbdssrcI+XEkyrsD8k
	 VnPzEKyNPYyKHWcWElE9kiwgUiZjq5Skk8xjkMnOJ9ounRHmXJLzsZS1NesobLdVKV7TI
	 eTSh9r9gNGnb5Q6HsxQ5FA/+eGA/+p9opHujMxTsvXb+7o1hhjlyGXJc26OoBhlqTqqVy
	 wyHd4bSPR+FUlnxJCBO+4xaFDmQbLRTxYn25qO0EuGkW4PKPNtClSkoxoOrJUQ9NOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0Q0cCKq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A8B606A692
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 20:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A8B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f0Q0cCKq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Irxl51579303;
	Tue, 8 Dec 2026 20:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=N6tg6WuXzPEffc+aEZJE07xZrviNn+60SdZ
	ssfqxA2I=; b=f0Q0cCKq3W2jcXV+iHIUUS795Fz+gU2eydnaz9ME234ZSQQJKyG
	SwCp1ZsaFjD1tw+np0WHy/hQcazeRlaTPZLyCpB5ggCBeYVUedXgipTLmSmeXjmh
	rD7yTvazAGTSvTumSnXDSezx7dm9jWfBp8dUGGe6yr7hqBh83/SSRt3kV9esR2If
	djhf8/L30Qcn71ghpIwpFXQJgBK+PdQzntNHr4G161rP9589duvCIBx/+9XyYT38
	krSNSvPV4mppU7JeVCnO4GYPUo0jrHtnPjhzshw3anw0lP3huU3PDJrCQdfTnJV2
	+jTwYFRO4Z/MHCr1URduJqNXhHSmS2LR0uw==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892vw1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 20:17:57 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KHrhY1680715;
	Tue, 8 Dec 2026 20:17:53 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B8KHreb1680706
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 20:17:53 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 61734659; Wed,  9 Dec 2026 01:47:53 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH v3 0/1] soc: qcom: pd-mapper: Add support for Qualcomm Maili
Date: Wed,  9 Dec 2026 01:47:49 +0530
Message-Id: <20261208201750.4009234-1-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: 2m2bKeiSyV9idT29P-uWw-_Bx-9BGwpg
X-Proofpoint-ORIG-GUID: 2m2bKeiSyV9idT29P-uWw-_Bx-9BGwpg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfXysubtuR5QHUQ
 ZE/v16BudgNRjylp81CUaRKErpQSSkvig66jMupo3gU4kDeGipPzlb0LLpm61ZoB/ZhN/jqV62w
 jagbmx+0gM/AlF3VdotIavSv9jDCs3O+9cnJzHEeYA4Sjm1rwJuyq2m5y0YOQuo87g3PqL4kic/
 tFHAxJTsg8mi37OjwahYlmG/KAcMrsnEDefPAchvgoPt9Pc6UwtXh0OvNCZEIdpARsXdyOMYphX
 tnT6rsViikKMA6eUUSphM/PdwofRMtYrelVvuJUdPPwbLqu0A+peqr05MjyZEBH8wWxIVHkOw2I
 wYW+vqolSSdQ5TMbuTsRr1kQKXFHmWxDVlXokY/ZTp7lSAxWwuQcALZ6jc4cRpbchL2/sz9KnJ6
 hmbFwSwsB4Z3f9ZgcfcX1sbJGnqeVmsW5stM6D7KXkZF77zQ9jH3p+OZYuq3YYT3rZXX0c6HLac
 tNHC39ads6R2m1vbGgg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b1865f6 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=Rijf9jn8vZ3H7Jyq7OoA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfXy76Oj7sghmVi
 WseyvBR9G8ZetgIiQa1OBfu9htFXuaoVYoi18zEnZyQMzciLx4SF5pBuLo20uUD7df3L2Q8p59N
 s5MO1z8bmjwq2Shuz+MP+ejdD8Bqw2A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080073

This series adds Qualcomm Maili SoC support to the pd-mapper.

The Maili SoC and MTP board compatibles are already documented
by commit e36a49b011bf ("dt-bindings: arm: qcom: Document Maili
SoC and its reference board").

Changes in v3:
   - Drop the DT binding patch as the Maili SoC and MTP board
     compatibles are already documented upstream.

Prasad Kumpatla (1):
  soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper

 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

-- 
2.34.1

