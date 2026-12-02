Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226960;
	b=q3g8wGq38wV5T0Wr87YQB904Pi2DyxHSDgUbZsXPxJ8sgrx8nM2cqcVqz7kxpqGJF6of
	 784rgb35GU7oLYjfcBpgZ/7VDWAaSUBlol7c6WmkFNymEnuAt/5OxC4kRXXdp7aaKRyZ7
	 lZVaaNOoZj/nrkAfIhOvASkc2nA9XgVDOmJ8jN6S2EWLTTDXI9PBRNvGjp7qSIyhanV/O
	 dW20eIU+5zpavIS/lDuz2zlsS+EKKMx1mJVctLA1znKa1DP+L73K6/IQFOhJDZhoweaRL
	 qBoqNrfZD86SSiaWT+JWtfjZyqltsNKPyTj++OWFSRwW/sxtRpuHC3TtT8Eg1BDFZYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
	b=j3vUAayKQwEuaJKqFfkObpuIJqSuaWmmMPl5ngZoHIfNChzYey6aONVKXwOVFvu1m7qZ
	 VEXqLm5Jgv07b/bBdXzxC/y0vNGT6byFoXdsSNA4ln7quQGZ+dXWn9oxkyWVOGB/6KkdS
	 ychG46FysLrm18Z/Bjm9psdrwznxdELCJYdaHaAX5M0UrknLqBysmR03SSbsQHVrJ5sw5
	 yG5xPK+qeHTJ3WY5OywpGRAUoZixF/grvk78GZMNZJ0cid+yBBX9DcA0B4ggvTCiqV83i
	 /P4DJaqVuJncZbMxkXEZ3OCWowCLz1PRETMbKcc3Fic/eZqWaVxBvuoLwthLzeby/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtgymoMP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgPDTvbm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34BF606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YtgymoMP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YgPDTvbm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ64R038418
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:55:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=; b=YtgymoMPtT1b6pYk
	HiytlD5Kf8MH+U0E5M42CWs/Qt8oIuqNn7jyo7qJ2IqfBL/tdXm7AqfCBmRPSiii
	D2qFO3APudi0Rvn2v8OkvB6g3pLVIEWIVyCfAlJ5lbrLnYdjzOiLQU8NReHxQLyp
	Jd2+bIehQRGVKBPQByN5usFu8EG+nF6ZV+mOV6LeV2KAaXyJEQ6yEfNwdtNLTfrL
	Lp/AZFPwA80y3N9CzYWzLpFKsLObXPjZiE3WINfaZE/6UsujSYYUZLgrjvWYnOY7
	YSrKIIS8GUE8jEE/LOG/6HFjfv/HxT6bY0uUZCFgejBbZI3sbrcKavGgt1MEOiK9
	EIAd2Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1dc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:55:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so14980486eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226958; x=1796831758; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
        b=YgPDTvbm1uZu8FG0R/RoHZolbpG5WUPBWAk6/1i+bHQz7Y0LjekdEUBRoXdT0Ma/M4
         Kv3NrdC7LT0kOvMkTQeIaabyki3U8z/1RBD5cP6WpnnTu2YKSiMUoXqgW6oHMEzFMKT1
         kG8afd1eZVOrmGO4GnAQuWIhs2hvfgIOq3k3uFayTULi/+aCVosRblQbo+LzBpxN6Y71
         c2x/mZOo7/zuSOdIKA1Qpu7gMSDz5T/D6xIKaLb1nao3NTWl/+2I9daHkB++t8fqr7WH
         l+buZ5bvCO7RuCOs5XMpmytjcrIMchDMyiTJkmfB9bJ0weuLAR6oZpFMJS0mMeiU4Eks
         Ij2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226958; x=1796831758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/YAVCBgOiUFf/pBlU/uGJ4hrU2iJL+ZSKYx3y7iyXh0=;
        b=lTpfQIWDFqrmx/bhqv08K203OLCiPnosAatBw+MSbcsV/NQFkE+mSv7q/eVZfqHdUl
         lC/KFew+9rwCuHhdRvmDIXwrx7AOhMTdsE/0BN6WYd4TIC0Zz7kt1yH9WXfesSmRT6m0
         k2Ptdm4FsT9Gh8fC75Hzlcx08SUCvVWLdBJDP6JJ8cUFUWjdwVUMf55AJ43T7h85gxYh
         LB3FF/t9BNxtJUUt4IxW8FidpsCVAFfUolfZssPVAIMfqpK4Q5TFNxn7MwX/VsK5eO0r
         CZCIJQkNplGt2JCKo7HqCeMGP4NfId/IWfUN829i11fz3JHEjgEQwp3ucSWHBUyRg6zb
         Uh6g==
X-Forwarded-Encrypted: i=1; AL+hErEl+4E4uZJJricoNOnmLDD5xMvN6JdzLf3XP1RmiMDMeb2R0QTUjm2KU1dvNnWg580odrm1bOzDQ2EhVUKo@vger.kernel.org
X-Gm-Message-State: APuU4Z+bVqyK+wR/kvaaRsBlKiCenJL7B0zy2eYoM4nsGW0ANakbOCad
	8xrotBfd26lI4Mvbr+3GaimoAlvi+QwUDxh6PKpEo9sk1dIB5+z6M40L3P5gKg68+Yg9QzJY3lt
	pwKnI/+qVgvPDYTX/rrLWWQGFrOoXj9fkO5sOWLuC94lDAuAbZDgJOByCq9hOuj99Lxot
X-Gm-Gg: AZFdTZdG17GXPvW1nRwjF9EPKGc1RMZzpz/HWq2KI7NcD+/f39dTeUf2miUdlCjy24T
	7HS2QeUGqMc4i5/Zg/cShoDGgL0FqPk27GZnbmhYuk3AMn801DSeyWJEeGC0t8mO0+rC9BGbhRP
	kG6aA9KVczoDzqVnFnjmQAMmPHhB7TbB9NEKGtnuDFc8h0WbaRFOH9v/cGFH0gYtTMJfbgpbelr
	lBvNLfRP1WZXdEwpxD7VYG6L71cbYldvMcjpDZixxavr7Y6ynFg2sogfukLAgk45dqaKxIuVE+z
	zgnpL1KK/gl57iTK6I6tPR0UlQam7je7/h6CAePgdIqONtuCRU+o+zK53PHTDL9nTqlTjAWS2kk
	qGwsJs8a+z9jMXeIGlpKhPZiKM2u4hm+w9iS/7/8KIu5tCgBnETXwvTyWmtq1KAPUOarCnTd1BA
	IW2sTw
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr31044028eec.18.1796226958340;
        Wed, 02 Dec 2026 07:55:58 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr31043991eec.18.1796226957762;
        Wed, 02 Dec 2026 07:55:57 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:57 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:25:40 +0530
Subject: [PATCH 2/2] arm64: dts: qcom: maili: Reserve hypervisor-owned
 memory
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
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-2-c8c894a2ef68@oss.qualcomm.com>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1251;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=1wVFpl/MYQXHUhkYGtkK0Fa0xz5bsM8wOSnrKbh2Ruk=;
 b=0kTkJyvNqAAYnB6+Ob7Utigk/PQ4LrgG3FNnQU84Cxx1ql9sg+7juvH5IkddfGWcaRYvZxtLa
 vOBdj68CJqBAd0IixUHpvSKpsF6+vC/5B83lhMhpKICfLhf8gHxx3pU
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b103f8f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cvCJp67efXDXCVtn5lUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: nQov3DOZGRwUNjTnDojVWrEQVhcrvQE1
X-Proofpoint-ORIG-GUID: nQov3DOZGRwUNjTnDojVWrEQVhcrvQE1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX3zcsFlQ2uNkU
 jwXXgtP1sm7yYY3/NdgSzuRmM2qb96HSpUsxp4ulNsEy7r/mZjdNniH1qrJQGOGOz+IymRsTXLk
 OpS1N/MUA2eGxc0rrPWxsokfyMuLidY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXwymx7MJHEgx0
 HSLxbW/dWkx3UWtjEIIg7lWrsXJ2X5P3CKrXfWCBVMXjLPIuRG2wBCkoECrfsNnPD4vESaI55OV
 UsPYoUWrw7eGzEv0onCUTYLy+aCMVoTwuhV2E9g3nbvieGpuo1eiF4WYzWeDac+W81uElZZ0YAS
 0UiMAAesjPKjCBQwm/cLA4T7qjKKytm2mH7CJwdqKYoSG2R1DFPzbIoRBHigmdJtmt2SrQzPrR1
 zk1OyFWh4ijsfZECMiPqUVsa0GqsKXxk9HBjQ6Noj+dNtJz1m61kaz+EHGP38w/nGaB5KlpLfDC
 EM2EBMLUD/D9xvS6qKtNMpEyjt3IWKA2Yro6VHEyE2cVFg0quehhIt5MFM0ouXiUP2cS2HE1aNx
 3pETic3/YBr8kw8txOp6jFqVEHFXz0CFiz91VHna4L1vGRIppfGaP8I9LgT842gG7pA3sFgBZwY
 EMcmghaTs/iqDH5JeEg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

Qualcomm Maili MTP is susceptible to a synchronous external abort
(ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
zeroing its reserved memory metadata. This fault is caused by the kernel
inadvertently accessing hypervisor-owned memory that is not properly
marked as reserved.

Add the missing no-map reserved-memory regions.

Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 0aa5bd4ea21c3aad928fb89d5d7c454e4e120f93..67fec15f6549c3d6ab40d0f5827205cc74d12d73 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -317,6 +317,16 @@ reserved-memory {
 		#size-cells = <2>;
 		ranges;
 
+		gunyah_hyp_mem: gunyah-hyp@80000000 {
+			reg = <0x0 0x80000000 0x0 0xe00000>;
+			no-map;
+		};
+
+		cpusys_vm_mem: cpusys-vm-mem@80e00000 {
+			reg = <0x0 0x80e00000 0x0 0x400000>;
+			no-map;
+		};
+
 		cpucp_slc_mem_sub: cpucp@81230000 {
 			reg = <0x0 0x81230000 0x0 0x1000>;
 			no-map;

-- 
2.34.1

