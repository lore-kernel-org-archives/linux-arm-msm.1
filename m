Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866472;
	b=UXvd6CO0Htcg1QZNY+JNhKjbxF3NWLLSTwxdXf64BbljjqcHVKsiayotqYTxzknWfy2R
	 LMfz3CGKARmzzd7PMeNm6xAoCpMSjH1EHcyiTyXuyMdI8J5OnimV1vzi4e7MGfHbfjAzo
	 UPMB16Zw3mAo1iynQ8al15pvtjBZptqxUN4UyQpKJ+oa+ENMjLgKqOUvh3+gUAIlclpAJ
	 jHdTDHc4bQG6Hl9QP5SpEEB4ixjFMjkWnJQyb0v6CZFb2CyLMGXgP1jVMYbx85JMV8VW9
	 Lnjbuq1K7S6nTpQsgVp0QsnFSdCj+IP1Xw19mNUnxeE5BGpfZikopb3hiTSD9yBzQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
	b=B5FTXuQMNi0PS/htzQQiM6v2jwO2d6SKoP+QlI6xE8m6j14xfSQFV4OWtcLpEsfnqO3X
	 8+C7/o7ZdSouJTBVzCYNozZv3wfG1ackcgjgVao8lQnke6oyl+OWTXjkNXtkSpt12fx4t
	 QKi12cQjgnLKBFObnW/UOhRiIlqbbXpdG66t/pb6L6qao5wb4FzdwVFvYqWrEhJsoQ4ll
	 GWeiwogQgtN17k2ICkifU2KWOWnHz9RQIQ1iLp13d83lDkH+ccPsJAkZIFcc9f31bulm5
	 ALbttXKpGksgtgbSjgikJ8JREHF61bimAVXZDa6DNsCH8sWtkr2fkMELYtl0sjIzNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9936606A681
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9936606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHPLXvIm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVYgm346479
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=; b=XXFLTKhYoY6UjME0
	2TG7AmEoJNsjexbMFlj+gCdnoo4CKTIfAuXxidAtX97QEsdDW+eeXJq1tZJdnC9g
	gfg58QK1oax20s9y4j20NTvLWS3MVtUwrBc6MPlRL8DUM98dA2VpDfwFFmQljgTQ
	0qL9ATBLnqEvcbUpVfJKcRYQpnRQcGphhCYNGpBrI3h9S4tc+nVhNONfono/WN+i
	+ktoYMuCDPfRaW/FgeHJANMqzdo8R2/ErJlOURIXey/QQw8OaAnrxNRUEb8lfvaI
	vGuvuKPbXml5RxPcTPdSky8kJuQc0VuzborjSabn3bAdMtE6yi23Tm4MhqVrr+H1
	JCAIgA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0uve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:21:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55dc6138cso1981415ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866470; x=1798471270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=QHPLXvImmjj4IytrNzjomp/UGe+lbV2RO27Tcl6d62gtz9VamY/t67d4DxxtmVvDG5
         0RhAJ9F4sKXo6xquNg7fZltClGRpsPnP+iMRQH2lVVCKzfkPlTb/El5bvg1iXcGdpk3y
         bwfFOsxPuUbHo5+Ec2aGN+JWbmjthQ2S9RuDVpJAqnP5mP8yQ+l60mxT74bFrtfibk/N
         eY3IYE4wfbnypIWuXAnGgkoLXuLioZTYVD/QvULklEa2M/P8JRnmeY/lnl+E/3xs6fhE
         8ANlA7vYrWLbvWbHo1+PMDJwwqAK+/Ov8jIC/NaojW8/srVwrM3aezlBoMB66QDNunxC
         ysDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866470; x=1798471270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=LZnFZ55xZqSWz813BPOGSddm+KtEj9deqcIrurGmI60AH1UbHuGVlGy4fiLE9YHX+H
         J2eh3lOCin2kDLldzRdwz5o35EpYnuXLj6R3A+/3QXP/5RJQGT2A6oEywUzqZQQp9ufz
         2ONhRrF6oUM08CLH+vipTqjRxuhR6KUu9vT4hfzNyJORMJwOi4c1ijkKt4wI8WxLhraj
         PvhCw+4kVehgKVox2D5QmxKOriRoyP9mQtzBSYmrtF3QMRjU/Zj20o+N5Nn4eozzdx8b
         PSzJ4EYsLFeWlRdV+MdqhIFr9d6O9HagMoACtu4fgTrXGApgKGWkW4/Yq9Q8Ui5sr7+J
         4VZA==
X-Forwarded-Encrypted: i=1; AL+hErErJUCQjIW5DYSJgcZ5DYy6WPicHF9cwllfHEmprbaKvRoltbVZpHvJ3pqo1/CN6wJiE2eLyUfLWu13HEO+@vger.kernel.org
X-Gm-Message-State: AB4q+uEtW/AyxHuObbAXdHhBbaYCOv5cuDFWC1cVzAdsMqTJzegcfVpe
	66/BO48yykL0AXMYIHMs7Ss0+Y4uICNh+0hvbpqc8z6yl9uqCtlzl2SQNiuLnQE8PQoVwHyMcTr
	M2yOqy249J+bIqk1bxEn5MECwCaRaTk8ec8WfeE5IiLdfq7rhgBIZRKrotIV8lSjSeNKN
X-Gm-Gg: AZFdTZfe3iC/3QIu/XAyNRpxwo1wg7rvg/zodu3WDZP3fAjJpDpZlF26hXdzWA5NGe+
	vjMtbUEVM0yb9Og+b4Ayn+9lt9VrXvu3CZ3FK7cBTGtEO9uXQM4+LD0LRgOU+j8o26yjaCDJxEA
	FfifXrzYNO5NK1cMr5QSA+bNAjY1hwF5/1tjSr/4pjkr3tYvdIREEXB/gdGbgrSpduhpGbcsMzx
	6gKYHt3HB787ivTZrXRnt2W3T409qEO+HdsWD7SGqZ/NSN0PjP26Sg0YY3LImoIaxN+A3CZOD1I
	uzv6Q3PHaURbaN4ehzylkLKtmdLdXt9NCM49G7QZbeoKHYsjYsaDoGrF6VNopm558JfTsNWz3zj
	ptGSVKDgSHaD0KFM0IBx7peEed3giUBAZWlHG3gUfKyZjwxy51z/nTAFGDDEHdLRYLq7HDTQcj4
	K46fgalf7NEz8pAGl4
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926875ad.10.1797866470519;
        Mon, 21 Dec 2026 07:21:10 -0800 (PST)
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926475ad.10.1797866469844;
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:37 +0530
Subject: [PATCH v6 3/3] MAINTAINERS: Add Qualcomm TPM driver entry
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
Message-Id: <20261221-tpm_qcom_driver-v6-3-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX1J/S86WQSYfi
 7SwPOWeZdZkqFeCQqG7X/qa3hVqJXjQfGgR97doDfxeqSRM/8t1f8Jo/TQ7UqA4LSZcPqO3jaG5
 oRcjl9n9BEfGp8IzvfKgITkYSY9b5fPapyUsYIEdAXQzl5gjc5HJBE3aQ1PI7dkDGwE37qg9Tk2
 jatlUuV1M/zxr0uTN0EynuIkO42ttMmZ+TFfX2ZnZSYadjkZZguelgQZjuH+He8+GW6Ya0QmbcU
 Oasg5mM9cU0XIRy3/6HFQUaS5Yj2ufNVoGvzmyvSijwO8XXdDHdHF4Dgd169JruraYfQ7V2CF1H
 t4Z4vofYcaP2wsPGvJzMcgRB7zvEqogAelALdH4+6IoF8jiA4AYWKXBNe0dYZwPQE8G0PxyjQ1F
 loLYoRH/Cq8wTCFF7FnrKet18R2NYavH1m2gzR2964SokE83g8ONE/F2DqG9ijWLDCgjQuKEvuv
 g/A2YmBTBs96ycbJETQ==
X-Proofpoint-ORIG-GUID: a-i1DaAYCIZ2wx-xihv-ePGRKfyxpzqX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfXwhOR+/NqqkrD
 sWJCkoFCWQX/js5LrE35Q29f1G3Lss6Au0RxdZRyVjEcWACsx2GiwXUD180A/VY8xeWczgynH5f
 iUILH6jXxeWcF2/eC8CNXwRjycDV+z8=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2943e7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tHMf5gnvwFDjO4kcr9MA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: a-i1DaAYCIZ2wx-xihv-ePGRKfyxpzqX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037

Add a dedicated MAINTAINERS entry for the Qualcomm TPM driver, which
uses the Qualcomm TEE interface (qcomtee) to communicate with a TPM
Trusted Application running in TrustZone.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 37bd0dbd65d5..91651256ddb0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23722,6 +23722,12 @@ S:	Maintained
 F:	Documentation/tee/qtee.rst
 F:	drivers/tee/qcomtee/
 
+QUALCOMM TPM DRIVER
+M:	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	drivers/char/tpm/tpm_qcom.c
+
 QUALCOMM TRUST ZONE MEMORY ALLOCATOR
 M:	Bartosz Golaszewski <brgl@kernel.org>
 L:	linux-arm-msm@vger.kernel.org

-- 
2.34.1

