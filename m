Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345362;
	b=qf/WjTIQp+nJA6iNAGL21tUsplKi0A3+jQeUI9O0taVGB4RN61N2m+m8UQ2vBFoUc+I6
	 fqzQkLnJdydPNUPpKf8SA7Kd7ioF/xzuta0AFsk0V4rtbOm469kmn1fSIJaw7Zh6m826U
	 c16ta/z2d0C7kqFKMZ7bpSMV7gYghT3Ns92eAAiwxPFDbhXzN4fHGBGwNuTR/6MdlLvPb
	 ucisRyk8q3XTbfBb3RvVcsXHGcBXz7pHG8P9nxIluM3GCVnkGX6rG4BLOJItEvz+KPUdK
	 MzBIhmvI7krWP2mHeAydL+5auWssnC23MucVpfH/xXH++6s9cWGWnIVct/VnasejJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
	b=23sjWrRC0heU6HT3ZVv3/4lpgfDDXa9lWCfuhAdzMyG2JD5SH+EyRQkU52ODydm79qFU
	 KVy67Tb9aceTvYn8stSDTSaHuG7RTVt+3xKyCQnUzCk3S00fRvjr2UMNPFSOwoLIVUh6Z
	 Fdocr84QOudJx8rRp9bZ4VlEJ5jsAbm4E6QHaT37YqwJ8Rmzi8qRdNEwsvEd+knaQxYyx
	 n+0btMh0rZiQkrh7o7wddQC3DpEWxRL7/EtCr0TyhsP4KjSkDv/4JfdSXe0VlrJOCcIqn
	 Y6scaOXDL9qH+ArGvSftUvs/mEdgg65oCgH8e9TyrbWQLvlGVvY9BLPV5ERN8NMl5Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92856606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92856606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVdCWPfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBcrKePR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1UwC065268
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LOEV3yI+uCPJZ2EMdkHwvNOd
	RZ7fKKOyWTAIf9YJPsc=; b=kVdCWPfZts3Ei5eqW+1D1+bgEBEwx4lAbQ9+cqDL
	MdxlmmR2Cd6QZ6O8rOtuwIXpH70BxYOSC0jl1x7P0ico8i5XjKarBoix26G1VSml
	Aqep5Nr0pinkqMmAGIhuhUb2i5wsy8KdIvLUp/Tlu0lEWTAbe5H1tzKqxww7LMry
	jkcKeNnh6oAusi73M9W1oKU1Z3AzgJT2jpZvDwLAtLRminkWb0UOK49KfCnerRz6
	Wvsm/ek7tfoqIveYzeOOkbCB1crlH26vVdhfTRN4XpqLIUtR+NGCtsd2o//eoOyA
	vWygGdDD1zBK6siW2P/9HsvBLbEtJoKPGsP+k8lnB4zYqg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52rxs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:36:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1096161eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345359; x=1797950159; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=MBcrKePR/a+VHGE0T9SQnlAlnw8bVfvCf8dwX2/cMbQoihhv6NVWpskwfbGD6JZ4Sc
         pivIbvMXlQTyzuoXhlmO8MldomIkpcPigoaTM0br6fkahXPTw4FyMz0UY4diQXIww+cm
         9LJUruhq0JI4JFt4FsCQotilzY9po8q2ACz38P1g5+TxSG0fHaGDNtL3gfoMwY0nkHei
         uaho+mY/b/HEokDuYmCJxK3RZCBH5k+eoFo3STwxNUrgwQFZdntnTOMda99VBdKwP5Vu
         2U54H9ZIIUQM2JMGfQj3xt0cnXIA2JuENOD+4hs22dmC4NK3NQdVfx3Nffzf94wpAdmj
         rNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345359; x=1797950159;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOEV3yI+uCPJZ2EMdkHwvNOdRZ7fKKOyWTAIf9YJPsc=;
        b=zw/Ws8ataQlIINjMpXwqg51c5yFNvafgkDmyTd0Zl64J/ytR59B6DahJf1CYUHIIU5
         /kb0wR75xzeP7Yllz9g2xcO5bau31Q0RJnVK/OidDOA3ggQCWyIgHtUIvUh4SXDkw+PU
         DuXx0IR46uyqDbJNyTmrNyUDeH0Lj5a2UbqhFUPF66jyBH6l+e+bEpcYxzc0lh3BVLwR
         c4HI/2EjwLB8z/NnlL4UqeTo+fxDhAH9wxHPVw3Cswkt6hGInJ5JwRWTms8XEIMY34//
         SvGh8Bvvok2gK5w8IYLzeS0i560j2iXxATVdVYdGDNp8HDSXIdDYvkfa3X3ORIYJR/Z/
         TKRQ==
X-Forwarded-Encrypted: i=1; AL+hErGUvR8L/Emlyog/qVWCJFEgHm+2Egr4ukw0+foipUwLBxmI8UCpfMlkiRtjGcHIOd5A7lri7iy5Tvj12EBY@vger.kernel.org
X-Gm-Message-State: AB4q+uEh09ul8A2CwAThWX1Lt18tt3h+PIQdPmecc8Toc0ShETFZYREM
	F2T94mXDV5Z08TjwYZlamiyzg3xM5xwLfDStbq83JU3fQNz0I1u56qQ2chVQloqKxkJY9ETYiam
	gfBfKWeO10msJeelWwZle/sDLXZisUEx/QkaYxBNyh+sZ7n+FZPgkyZrdM/2sxmOKTt/d
X-Gm-Gg: AZFdTZfA9GqVwk0A8Cej+aV0ycOQZFvfa2SZXNStv+lvLUKgDMyAti23EOcyFs0VytJ
	MRhLbE8OaP3zYDY967PPLosT4jdhDbXzc0Idy9aHU3/dGNdR/kmgTnyZ4mV+611U8noxFne6VH3
	Sbg6fRtKDxeBbn0bEC3Mbnx92guy8/ndxZqJg8RdAnbglw4ijhvtaSlasZ0vL/ogSuTm/2ieD7A
	/TU/kb3m5TkdylWfwnEv9E97drCrQG137swjegJdrMLZYevo4+JSI0fIdn8L5Le3s8UQSJzN31n
	djotdyBMvvyp5CFtBEeCV8+2bi9A8Y0EeF1Pw/wrjslp8+XGTkQIP0JCCQpPFl7PmR/MKSCnpBE
	uQMoUnR2+Oq+gOj3943QfKvESzvOC5WpfDmQXq6hjmzs3wPHqwJ5oHcXJpg0dv7FmgJL7oVE91R
	29HVJZv67k48Tc1LTaTYFL5Xojmw==
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141137eec.12.1797345359202;
        Tue, 15 Dec 2026 06:35:59 -0800 (PST)
X-Received: by 2002:a05:7300:a14c:b0:386:cef4:1ffc with SMTP id 5a478bee46e88-38a40adf81dmr3141105eec.12.1797345358641;
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm1468809eec.24.2026.12.15.06.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:35:58 -0800 (PST)
Date: Tue, 15 Dec 2026 22:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Message-ID: <ayFQSIv1pLs-vYTe@QCOM-aGQu4IUr3Y>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
 <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
 <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b215050 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=F6Esq1VOtc7NinodXdAA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXw54iIo5QhWqi
 DXFotl/nvhILG2Ug+Z980O+vB4BDsQl2zmKOYS13AppXLcBmwTFl4qLKs2+TI3lbDJ0ZwLBjpSs
 SxY4PWq8hW3llCSvSKhdxbX0vbM+sE+dupXWhTwL/TkdxiydYWUN+E6AeJhfTnk9QEGaiiEZ0td
 hHAgElJtyLvtFZZxXNEWZlI5GSYVEYtuTNa6zDjDygeFZOmlNYyv2XSqhobHAGn5hOuDwoqsUUm
 GwkTcKOxPW83J90XGOTJLtMpLad0SgYohMC5aEP/cWho4K/gvyV+VTZ+vOuYuv9tyaZc10CtO62
 GHZ436lR3MWsVeZ8jUzSwQSfzQYHEK/xZvjHNeyJQ9IN2wvPH7ECMX/oANkHHCmGOTZLRZAHdW8
 FP8wlzKuWNX8MA7AGxbLsFO/F4JVE5HPIr/9RDGkjiQm+yk7OUIoGzVrGU7bVc3iyc4/exHafWB
 8ClruK+FnL5y95Q29dQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX6R4LINg33/V/
 HfJEsugfZwkvGjdWswOA8XdteUuynASWjc88wAOymlYO6r8o5/gf+eewokbhx2vGC7rPz0zYVl4
 BTRSbvFACOpv/rXrk9c0TtyC4cBuJdk=
X-Proofpoint-ORIG-GUID: 1kwdMBsvWasHyaRj9aR3vm0TAw60bwcc
X-Proofpoint-GUID: 1kwdMBsvWasHyaRj9aR3vm0TAw60bwcc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

On Mon, Dec 14, 2026 at 10:33:25PM +0530, Ajay Kumar Nandam wrote:

[...]

> With your three patches, Mohit's GPR callback-registration fix and the
> SoundWire recovery changes, I've validated four consecutive ADSP restarts on
> Glymur CRD using next-20261209. Playback passed 20/20 attempts and capture
> worked.

Thanks for the testing, Ajay! I appreciated it!

Would you leave a Test-by then?

Shawn
